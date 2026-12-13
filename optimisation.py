import csv
from pathlib import Path
from datetime import datetime
import numpy as np
from scipy.optimize import minimize
from lancer_serpent import (
    construire_parametres,
    preparer_entree,
    lancer_calcul,
    extraire_keff,
    verifier_parametres,
)

from masse_plutonium import calculer_objectif

# ============================================================
# HISTORIQUE DES SIMULATIONS
# ============================================================

DOSSIER_HISTORIQUE = Path("output")
FICHIER_HISTORIQUE = DOSSIER_HISTORIQUE / "historique_optimisation.csv"



def enregistrer_simulation(variables, resultat=None, erreur=None):
    """
    Ajoute une simulation dans le fichier CSV.
    Enregistre également les simulations échouées.
    """

    DOSSIER_HISTORIQUE.mkdir(parents=True, exist_ok=True)

    fichier_existant = FICHIER_HISTORIQUE.exists()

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
# 1. VARIABLES D'OPTIMISATION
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

# Vecteur initial dans l'ordre défini ci-dessus
X_INITIAL = np.array([
    VALEURS_INITIALES[nom]
    for nom in NOMS_VARIABLES
], dtype=float)


# ============================================================
# 2. BORNES INDIVIDUELLES
# ============================================================

BORNES = [
    (250.0, 500.0),    # rayon_100_hexxc
    (0.1, 500.0),      # rayon_200_cyl
    (0.1, 500.0),      # rayon_300_cyl
    (-250.0, -100.0),  # bas_absolu_z_400
    (100.0, 250.0),    # haut_absolu_z_405
    (-250.0, 250.0),   # haut_plenum_inf_401
    (-250.0, 250.0),   # haut_reflect_inf_402
    (-250.0, 250.0),   # haut_coeur_int_403
    (-250.0, 250.0),   # haut_plenum_sup_404
    (0.10, 0.25),      # Pu-Am interne
    (0.10, 0.25),      # Pu-Am externe
]


# Écart minimal entre deux surfaces successives (cm)
ECART_MIN = 0.1


# ============================================================
# 3. CONVERSION VECTEUR -> DICTIONNAIRE
# ============================================================

def vecteur_vers_parametres(x):
    """
    Convertit le vecteur de 11 variables en dictionnaire.
    """
    return {
        nom: float(valeur)
        for nom, valeur in zip(NOMS_VARIABLES, x)
    }


# ============================================================
# 4. CONTRAINTES GEOMETRIQUES
# ============================================================

def contraintes_geometriques(x):
    """
    SLSQP exige des contraintes de type :
        contrainte(x) >= 0

    On impose :
        R100 > R200 > R300 > 0

        z400 < z401 < z402 < z403 < z404 < z405
    """

    p = vecteur_vers_parametres(x)

    contraintes = [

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
    ]

    return np.array(contraintes)


# ============================================================
# 5. VERIFICATION DU POINT INITIAL
# ============================================================

def verifier_point_initial():

    print("\n========== VERIFICATION OPTIMISATION ==========")

    print("\nVariables initiales :")

    for nom, valeur in zip(NOMS_VARIABLES, X_INITIAL):
        print(f"{nom:35s} : {valeur:.6f}")

    # Vérification des bornes
    bornes_valides = all(
        borne_inf <= valeur <= borne_sup
        for valeur, (borne_inf, borne_sup)
        in zip(X_INITIAL, BORNES)
    )

    # Vérification des contraintes géométriques
    valeurs_contraintes = contraintes_geometriques(X_INITIAL)

    geometrie_valide = np.all(valeurs_contraintes >= 0.0)

    print("\nBornes individuelles :", bornes_valides)
    print("Contraintes géométriques :", geometrie_valide)

    print("\nValeurs des contraintes géométriques :")

    for i, valeur in enumerate(valeurs_contraintes, start=1):
        print(f"Contrainte {i} : {valeur:.6f}")

    print("\nRésultat :")

    if bornes_valides and geometrie_valide:
        print("Le point initial est admissible.")
    else:
        print("ERREUR : le point initial n'est pas admissible.")

    print("===============================================\n")

    return bornes_valides and geometrie_valide

# ============================================================
# 6. EVALUATION D'UN CANDIDAT AVEC SERPENT
# ============================================================

# ============================================================
# EVALUATION D'UN CANDIDAT AVEC SERPENT
# ============================================================

def evaluer_candidat(x):

    variables = vecteur_vers_parametres(x)

    try:

        # Construction des 15 paramètres SERPENT
        parametres = construire_parametres(variables)

        # Vérification des paramètres
        verifier_parametres(parametres)

        # Préparation du fichier d'entrée
        fichier_input = preparer_entree(variables)

        # Lancement de SERPENT
        lancer_calcul(fichier_input)

        # Extraction de keff et de son incertitude
        keff, incertitude_keff = extraire_keff()

        # Calcul de la masse de plutonium et de l'objectif
        bilan = calculer_objectif(parametres)

        # Résultats complets
        resultat = {
            "keff": keff,
            "incertitude_keff": incertitude_keff,
            **bilan,
        }

        # Enregistrement CSV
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
# 7. TEST DE LA CHAINE COMPLETE AU POINT INITIAL
# ============================================================

if __name__ == "__main__":

    if not verifier_point_initial():
        raise RuntimeError(
            "Le point initial n'est pas admissible."
        )

    print("\nLancement du test SERPENT au point nominal...")

    resultat = evaluer_candidat(X_INITIAL)

'''
if __name__ == "__main__":

    if not verifier_point_initial():
        raise RuntimeError(
            "Le point initial n'est pas admissible."
        )

    print("\nLancement du test SERPENT au point nominal...")

    resultat = evaluer_candidat(X_INITIAL)

    keff_reference = 1.07008
    tolerance_keff = 0.00268

    ecart_keff = abs(
        resultat["keff"] - keff_reference
    )

    print("\n========== COMPARAISON A LA REFERENCE ==========")
    print(f"k_eff de référence : {keff_reference:.8f}")
    print(f"k_eff calculé      : {resultat['keff']:.8f}")
    print(f"Écart absolu       : {ecart_keff:.8f}")
    print(f"Tolérance provisoire : {tolerance_keff:.8f}")

    if ecart_keff <= tolerance_keff:
        print("Compatibilité avec la référence : OUI")
    else:
        print("Compatibilité avec la référence : NON")

    print("================================================")
'''