"""
Contraintes du problème d'optimisation MOX.

Ce module :
- vérifie les bornes des variables géométriques et de composition ;
- vérifie la cohérence géométrique (rayons et ordre axial) ;
- calcule le volume actif total, variable selon la géométrie ;
- calcule la puissance thermique correspondant à la densité de puissance de référence ;
- vérifie séparément la proximité du k_eff à la référence.

Il ne lance ni SERPENT ni SciPy.
Les paramètres transmis aux fonctions sont le dictionnaire de 15 paramètres
produit par construire_parametres() dans lancer_serpent.py.
"""

import numpy as np


# ============================================================================
# 1. REFERENCES DU MODELE INITIAL
# ============================================================================

# Géométrie initiale (cm)
R100_INITIAL = 328.92
R200_INITIAL = 241.30
R300_INITIAL = 183.42

Z400_INITIAL = -155.58
Z401_INITIAL = -65.67
Z402_INITIAL = -35.50
Z403_INITIAL = 65.06
Z404_INITIAL = 75.11
Z405_INITIAL = 155.58

HAUTEUR_ACTIVE_INITIALE = Z403_INITIAL - Z402_INITIAL

VOLUME_COEUR_INITIAL = (
    np.pi * R200_INITIAL**2 * HAUTEUR_ACTIVE_INITIALE
)

# Résultat de la simulation SERPENT nominale paramétrée
KEFF_REFERENCE = 1.07008
INCERTITUDE_KEFF_REFERENCE = 0.00134

# Tolérance provisoire : deux fois l'incertitude de référence.
# À réévaluer avec les incertitudes de chaque simulation candidate.
TOLERANCE_KEFF = 2.0 * INCERTITUDE_KEFF_REFERENCE


# ============================================================================
# 2. BORNES DES VARIABLES
# ============================================================================

BORNES = {
    # Géométrie radiale (cm)
    "rayon_100_hexxc": (250.0, 500.0),

    # Géométrie axiale absolue (cm)
    "bas_absolu_z_400": (-250.0, -100.0),
    "haut_absolu_z_405": (100.0, 250.0),

    # Composition PuAm dans la phase combustible
    "pu_am_tot_inner_fuel_13": (0.10, 0.25),
    "pu_am_tot_outer_fuel_23": (0.10, 0.25),
}

# Les variables suivantes n'ont pas de bornes numériques indépendantes :
# elles sont limitées par les relations de cohérence ci-dessous.
VARIABLES_SANS_BORNES_INDEPENDANTES = (
    "rayon_200_cyl",
    "rayon_300_cyl",
    "haut_plenum_inf_401",
    "haut_reflect_inf_402",
    "haut_coeur_int_403",
    "haut_plenum_sup_404",
)


# ============================================================================
# 3. OUTILS DE VALIDATION
# ============================================================================

def _valeur(parametres, cle):
    """Retourne une valeur numérique finie ou lève une erreur explicite."""
    if cle not in parametres:
        raise KeyError(f"Paramètre manquant : {cle}")

    valeur = float(parametres[cle])

    if not np.isfinite(valeur):
        raise ValueError(f"Le paramètre {cle} n'est pas fini : {valeur}")

    return valeur


def calculer_volume_coeur(parametres):
    """
    Calcule le volume géométrique actif total, en cm3.

    Le cœur actif est un cylindre de rayon R200 et de hauteur z403-z402.
    R300 ne change que le partage du volume entre cœur interne et externe.
    """
    rayon = _valeur(parametres, "rayon_200_cyl")
    z_bas_actif = _valeur(parametres, "haut_reflect_inf_402")
    z_haut_actif = _valeur(parametres, "haut_coeur_int_403")

    hauteur = z_haut_actif - z_bas_actif

    if rayon <= 0.0:
        raise ValueError("Le rayon R200 doit être strictement positif.")

    if hauteur <= 0.0:
        raise ValueError("La hauteur active z403-z402 doit être positive.")

    return float(np.pi * rayon**2 * hauteur)




def verifier_geometrie(parametres):
    """
    Vérifie les bornes et relations géométriques.

    Retourne une liste de messages d'erreur ; liste vide = géométrie valide.
    """
    erreurs = []

    # Vérification des bornes numériques explicites
    for cle, (minimum, maximum) in BORNES.items():
        try:
            valeur = _valeur(parametres, cle)
        except (KeyError, ValueError) as exc:
            erreurs.append(str(exc))
            continue

        if not minimum <= valeur <= maximum:
            erreurs.append(
                f"{cle}={valeur:g} hors des bornes "
                f"[{minimum:g}, {maximum:g}]."
            )

    # Lecture des rayons
    try:
        r100 = _valeur(parametres, "rayon_100_hexxc")
        r200 = _valeur(parametres, "rayon_200_cyl")
        r300 = _valeur(parametres, "rayon_300_cyl")

        if r200 <= 0.0:
            erreurs.append("Le rayon R200 doit être strictement positif.")
        if r300 <= 0.0:
            erreurs.append("Le rayon R300 doit être strictement positif.")
        if r300 >= r200:
            erreurs.append("Le rayon R300 doit être strictement inférieur à R200.")
        if r200 > r100:
            erreurs.append(
                "Le cylindre R200 dépasse l'apothème de l'hexagone R100."
            )
    except (KeyError, ValueError) as exc:
        erreurs.append(str(exc))

    # Ordre strict des six plans axiaux
    cles_z = (
        "bas_absolu_z_400",
        "haut_plenum_inf_401",
        "haut_reflect_inf_402",
        "haut_coeur_int_403",
        "haut_plenum_sup_404",
        "haut_absolu_z_405",
    )

    valeurs_z = []
    for cle in cles_z:
        try:
            valeurs_z.append(_valeur(parametres, cle))
        except (KeyError, ValueError) as exc:
            erreurs.append(str(exc))

    if len(valeurs_z) == len(cles_z):
        for i in range(len(valeurs_z) - 1):
            if not valeurs_z[i] < valeurs_z[i + 1]:
                erreurs.append(
                    f"Ordre axial invalide : {cles_z[i]} doit être "
                    f"strictement inférieur à {cles_z[i + 1]}."
                )

    return erreurs


def verifier_composition(parametres):
    """
    Vérifie les compositions combustible.

    Les teneurs O restent fixées à 2 ; U = 1 - PuAm.
    Les fractions PuAm sont des coefficients de composition du combustible,
    et ne doivent pas être interprétées comme des fractions massiques.
    """
    erreurs = []

    cles_puam = (
        "pu_am_tot_inner_fuel_13",
        "pu_am_tot_outer_fuel_23",
    )

    cles_uranium = (
        "u_tot_inner_fuel_13",
        "u_tot_outer_fuel_23",
    )

    cles_oxygene = (
        "o_tot_inner_fuel_13",
        "o_tot_outer_fuel_23",
    )

    for cle_pu, cle_u, cle_o in zip(
        cles_puam, cles_uranium, cles_oxygene
    ):
        try:
            puam = _valeur(parametres, cle_pu)
            uranium = _valeur(parametres, cle_u)
            oxygene = _valeur(parametres, cle_o)
        except (KeyError, ValueError) as exc:
            erreurs.append(str(exc))
            continue

        minimum, maximum = BORNES[cle_pu]

        if not minimum <= puam <= maximum:
            erreurs.append(
                f"{cle_pu}={puam:g} hors des bornes "
                f"[{minimum:g}, {maximum:g}]."
            )

        uranium_attendu = 1.0 - puam

        if not np.isclose(uranium, uranium_attendu, rtol=0.0, atol=1e-10):
            erreurs.append(
                f"{cle_u} doit valoir 1 - {cle_pu} "
                f"({uranium_attendu:.10f}), valeur reçue : {uranium:.10f}."
            )

        if not np.isclose(oxygene, 2.0, rtol=0.0, atol=1e-10):
            erreurs.append(
                f"{cle_o} doit rester égal à 2, valeur reçue : {oxygene:g}."
            )

    return erreurs


def verifier_parametres(parametres):
    """
    Vérifie toutes les contraintes de bornes, géométrie et composition.

    Retourne (valide, erreurs).
    """
    erreurs = []
    erreurs.extend(verifier_geometrie(parametres))
    erreurs.extend(verifier_composition(parametres))

    return len(erreurs) == 0, erreurs



PUISSANCE_THERMIQUE_REFERENCE = 3600.0

DENSITE_PUISSANCE_REFERENCE = (
    PUISSANCE_THERMIQUE_REFERENCE
    / (VOLUME_COEUR_INITIAL / 1e6)
)


def calculer_puissance_thermique(parametres):

    volume_m3 = calculer_volume_coeur(parametres) / 1e6

    return DENSITE_PUISSANCE_REFERENCE * volume_m3


def calculer_densite_puissance(parametres, puissance_mwth):

    volume_m3 = calculer_volume_coeur(parametres) / 1e6

    return puissance_mwth / volume_m3




# ============================================================================
# 4. CONTRAINTE DE CRITICITE
# ============================================================================

def criticite_admissible(
    keff,
    keff_reference=KEFF_REFERENCE,
    tolerance=TOLERANCE_KEFF,
):
    """
    Vérifie la proximité du keff à la référence actuelle.

    L'incertitude Monte-Carlo du candidat doit être examinée séparément :
    ce test simple ne réalise pas de comparaison statistique complète.
    """
    return abs(float(keff) - keff_reference) <= tolerance


# ============================================================================
# 5. AFFICHAGE ET TEST DU CAS INITIAL
# ============================================================================

def afficher_bilan(parametres):
    """Affiche les résultats des contrôles sur un jeu de paramètres."""
    valide, erreurs = verifier_parametres(parametres)

    volume = calculer_volume_coeur(parametres)

    volume_m3 = volume / 1e6
    puissance = calculer_puissance_thermique(parametres)

    print(f"Volume actif : {volume:.2f} cm3")
    print(f"Volume actif : {volume_m3:.6f} m3")
    print(f"Densité de puissance de référence : "f"{DENSITE_PUISSANCE_REFERENCE:.4f} MWth/m3")
    print(f"Puissance thermique calculée : {puissance:.2f} MWth")

    print("========== CONTROLE DES CONTRAINTES ==========")
    print(f"Géométrie et composition : {'VALIDES' if valide else 'NON VALIDES'}")
    print(f"Volume actif : {volume:.2f} cm3")
    print(f"k_eff de référence : {KEFF_REFERENCE:.5f}")
    print(f"Tolérance k_eff provisoire : +/- {TOLERANCE_KEFF:.5f}")

    if erreurs:
        print("\nErreurs détectées :")
        for erreur in erreurs:
            print(f" - {erreur}")
    else:
        print("\nAucune violation des bornes ou relations géométriques.")

    
    print("===============================================")


if __name__ == "__main__":
    # Import effectué uniquement lors de l'exécution directe du script.
    # Cela évite une dépendance circulaire lors d'un import depuis un autre module.
    from lancer_serpent import construire_parametres

    parametres_initiaux = construire_parametres()
    afficher_bilan(parametres_initiaux)
    
    print("\n========== TEST GEOMETRIE MODIFIEE ==========")

    parametres_test = parametres_initiaux.copy()

    # Modification du rayon externe du cœur actif
    parametres_test["rayon_200_cyl"] = 230.0

    volume_test = calculer_volume_coeur(parametres_test)
    puissance_test = calculer_puissance_thermique(parametres_test)

    densite_test = calculer_densite_puissance(
        parametres_test,
        puissance_test
    )

    print(f"Volume actif : {volume_test / 1e6:.6f} m3")
    print(f"Puissance thermique : {puissance_test:.2f} MWth")
    print(f"Densité de puissance : {densite_test:.4f} MWth/m3")

    print("==============================================")
