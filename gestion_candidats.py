import csv
from pathlib import Path
from datetime import datetime

import numpy as np

from lancer_serpent import (
    construire_parametres,
    preparer_entree,
    lancer_calcul,
    extraire_keff,
    verifier_parametres,
)

from masse_plutonium import calculer_objectif


# ============================================================
# 1. CONFIGURATION DU PROBLEME
# ============================================================

NOMS_VARIABLES = [
    "rayon_100_hexxc",
    "rayon_200_cyl",
    "rayon_300_cyl",
    "bas_absolu_z_400",
    "haut_absolu_z_405",
    "haut_plenum_inf_401",
    "haut_reflect_inf_402",
    "haut_coeur_int_403",
    "haut_plenum_sup_404",
    "pu_am_tot_inner_fuel_13",
    "pu_am_tot_outer_fuel_23",
]

VALEURS_INITIALES = {
    "rayon_100_hexxc": 328.92,
    "rayon_200_cyl": 241.30,
    "rayon_300_cyl": 183.42,
    "bas_absolu_z_400": -155.58,
    "haut_absolu_z_405": 155.58,
    "haut_plenum_inf_401": -65.67,
    "haut_reflect_inf_402": -35.50,
    "haut_coeur_int_403": 65.06,
    "haut_plenum_sup_404": 75.11,
    "pu_am_tot_inner_fuel_13": 0.162884,
    "pu_am_tot_outer_fuel_23": 0.180055,
}

BORNES = [
    (250.0, 500.0),
    (0.1, 500.0),
    (0.1, 500.0),
    (-250.0, -100.0),
    (100.0, 250.0),
    (-250.0, 250.0),
    (-250.0, 250.0),
    (-250.0, 250.0),
    (-250.0, 250.0),
    (0.10, 0.25),
    (0.10, 0.25),
]

ECART_MIN = 0.1

# Référence neutronique provisoire
KEFF_REFERENCE = 1.07008
TOLERANCE_KEFF = 0.00268

# Pénalités numériques
PENALITE_GEOMETRIE = 1.0e6
COEFFICIENT_PENALITE_KEFF = 1000.0

# Historique
DOSSIER_HISTORIQUE = Path("output")
FICHIER_HISTORIQUE = DOSSIER_HISTORIQUE / "historique_optimisation.csv"

CHAMPS_HISTORIQUE = [
    "date_heure",
    "statut",
    *NOMS_VARIABLES,
    "keff",
    "incertitude_keff",
    "volume_interne_cm3",
    "volume_externe_cm3",
    "masse_pu_interne_kg",
    "masse_pu_externe_kg",
    "masse_pu_totale_kg",
    "puissance_thermique_mwth",
    "objectif_kg_pu_par_mwth",
    "erreur",
]

# Cache des simulations déjà réalisées
CACHE_EVALUATIONS = {}

# ============================================================
# 2. NORMALISATION DES VARIABLES
# ============================================================

def normaliser_vecteur(x_physique):
    """
    Transforme les variables physiques en variables normalisées
    comprises entre 0 et 1.
    """

    x_physique = np.asarray(x_physique, dtype=float)

    bornes_inf = np.array([b[0] for b in BORNES])
    bornes_sup = np.array([b[1] for b in BORNES])

    return (x_physique - bornes_inf) / (bornes_sup - bornes_inf)


def denormaliser_vecteur(u):
    """
    Transforme les variables normalisées en variables physiques.
    """

    u = np.asarray(u, dtype=float)

    bornes_inf = np.array([b[0] for b in BORNES])
    bornes_sup = np.array([b[1] for b in BORNES])

    return bornes_inf + u * (bornes_sup - bornes_inf)


def vecteur_vers_parametres(x):
    """
    Transforme un vecteur physique en dictionnaire.
    """

    return {
        nom: float(valeur)
        for nom, valeur in zip(NOMS_VARIABLES, x)
    }


# ============================================================
# 3. CONTRAINTES GEOMETRIQUES
# ============================================================

def contraintes_geometriques(x):
    """
    Toutes les contraintes doivent être positives ou nulles.
    """

    p = vecteur_vers_parametres(x)

    return np.array([

        # Contraintes radiales
        p["rayon_100_hexxc"]
        - p["rayon_200_cyl"]
        - ECART_MIN,

        p["rayon_200_cyl"]
        - p["rayon_300_cyl"]
        - ECART_MIN,

        p["rayon_300_cyl"] - ECART_MIN,

        # Contraintes axiales
        p["haut_plenum_inf_401"]
        - p["bas_absolu_z_400"]
        - ECART_MIN,

        p["haut_reflect_inf_402"]
        - p["haut_plenum_inf_401"]
        - ECART_MIN,

        p["haut_coeur_int_403"]
        - p["haut_reflect_inf_402"]
        - ECART_MIN,

        p["haut_plenum_sup_404"]
        - p["haut_coeur_int_403"]
        - ECART_MIN,

        p["haut_absolu_z_405"]
        - p["haut_plenum_sup_404"]
        - ECART_MIN,
    ])


def verifier_admissibilite_geometrique(x):
    """
    Vérifie les bornes individuelles et les contraintes géométriques.
    """

    x = np.asarray(x, dtype=float)

    if len(x) != len(BORNES):
        return False

    bornes_valides = all(
        borne_inf <= valeur <= borne_sup
        for valeur, (borne_inf, borne_sup) in zip(x, BORNES)
    )

    geometrie_valide = np.all(
        contraintes_geometriques(x) >= 0.0
    )

    return bornes_valides and geometrie_valide


# ============================================================
# 4. HISTORIQUE CSV
# ============================================================

def enregistrer_simulation(variables, resultat=None, erreur=None):

    DOSSIER_HISTORIQUE.mkdir(parents=True, exist_ok=True)

    fichier_existant = (
        FICHIER_HISTORIQUE.exists()
        and FICHIER_HISTORIQUE.stat().st_size > 0
    )

    ligne = {
        "date_heure": datetime.now().astimezone().isoformat(
            timespec="seconds"
        ),
        "statut": "ECHEC" if erreur else "SUCCES",
        **variables,
        "erreur": str(erreur) if erreur else "",
    }

    if resultat is not None:
        ligne.update(resultat)

    with open(
        FICHIER_HISTORIQUE,
        mode="a",
        newline="",
        encoding="utf-8",
    ) as fichier:

        writer = csv.DictWriter(
            fichier,
            fieldnames=CHAMPS_HISTORIQUE,
            extrasaction="ignore",
        )

        if not fichier_existant:
            writer.writeheader()

        writer.writerow(ligne)

    print(f"Historique enregistré : {FICHIER_HISTORIQUE}")


# ============================================================
# 5. EVALUATION D'UN CANDIDAT PHYSIQUE
# ============================================================

def evaluer_candidat_physique(x):

    variables = vecteur_vers_parametres(x)

    # Identification du candidat pour le cache
    cle = tuple(np.round(np.asarray(x, dtype=float), 10))

    if cle in CACHE_EVALUATIONS:
        print("\nCandidat déjà simulé : récupération du cache.")
        return CACHE_EVALUATIONS[cle].copy()

    if not verifier_admissibilite_geometrique(x):
        raise ValueError(
            "Candidat rejeté : bornes ou contraintes géométriques non respectées."
        )

    try:

        parametres = construire_parametres(variables)

        verifier_parametres(parametres)

        fichier_input = preparer_entree(variables)

        lancer_calcul(fichier_input)

        keff, incertitude_keff = extraire_keff()

        bilan = calculer_objectif(parametres)

        resultat = {
            "keff": keff,
            "incertitude_keff": incertitude_keff,
            **bilan,
        }

        # Mémorisation du résultat
        CACHE_EVALUATIONS[cle] = resultat.copy()


        enregistrer_simulation(
            variables,
            resultat=resultat,
        )

        print("\n========== BILAN DU CANDIDAT ==========")
        print(f"k_eff                  : {keff:.8f}")
        print(f"Incertitude k_eff      : {incertitude_keff:.8f}")
        print(
            f"Masse Pu totale        : "
            f"{bilan['masse_pu_totale_kg']:.2f} kg"
        )
        print(
            f"Puissance thermique    : "
            f"{bilan['puissance_thermique_mwth']:.2f} MWth"
        )
        print(
            f"Objectif J             : "
            f"{bilan['objectif_kg_pu_par_mwth']:.8f} kg Pu/MWth"
        )
        print("=======================================\n")

        return resultat

    except Exception as exc:

        enregistrer_simulation(
            variables,
            erreur=repr(exc),
        )

        raise


# ============================================================
# 6. FONCTION OBJECTIF POUR NELDER-MEAD
# ============================================================

def fonction_objectif_normalisee(u):
    """
    Fonction appelée par Nelder-Mead.

    Elle reçoit des variables normalisées entre 0 et 1,
    les transforme en variables physiques, puis évalue SERPENT.

    Les candidats géométriquement invalides sont rejetés
    sans lancer SERPENT.
    """

    u = np.asarray(u, dtype=float)

    # Vérification des bornes normalisées
    if np.any(u < 0.0) or np.any(u > 1.0):
        return PENALITE_GEOMETRIE

    # Retour aux variables physiques
    x = denormaliser_vecteur(u)

    # Rejet des candidats géométriquement invalides
    if not verifier_admissibilite_geometrique(x):

        contraintes = contraintes_geometriques(x)

        violation = np.sum(
            np.maximum(0.0, -contraintes)
        )

        return PENALITE_GEOMETRIE + violation

    # Simulation SERPENT
    resultat = evaluer_candidat_physique(x)

    objectif = resultat["objectif_kg_pu_par_mwth"]

    keff = resultat["keff"]
    incertitude_keff = resultat["incertitude_keff"]

    keff_admissible = (
        KEFF_REFERENCE - TOLERANCE_KEFF
        <= keff
        <= KEFF_REFERENCE + TOLERANCE_KEFF  
    )

    print(f"k_eff             : {keff:.8f} ± {incertitude_keff:.8f}")
    print(f"k_eff admissible  : {keff_admissible}")

    # Écart à la référence
    ecart_keff = abs(keff - KEFF_REFERENCE)

    # Dépassement éventuel de la tolérance
    depassement = max(
        0.0,
        ecart_keff - TOLERANCE_KEFF,
    )

    # Pénalité de criticité
    penalite_keff = COEFFICIENT_PENALITE_KEFF * (
        depassement / TOLERANCE_KEFF
    )**2

    objectif_penalise = objectif + penalite_keff

    print(f"Objectif physique : {objectif:.8f}")
    print(f"Pénalité keff     : {penalite_keff:.8f}")
    print(f"Objectif utilisé  : {objectif_penalise:.8f}")

    return objectif_penalise
