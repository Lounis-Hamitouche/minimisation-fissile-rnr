"""
Calcul de la masse totale de plutonium dans le cœur MOX.

Les densités atomiques sont reconstruites à partir des définitions
des matériaux SERPENT et des coefficients des cartes mix.

Les fractions isotopiques Pu-Am restent fixes.
Les coefficients Pu-Am interne et externe sont variables.
"""

import numpy as np

from contraintes import (
    calculer_volume_coeur,
    calculer_puissance_thermique,
)


# ============================================================
# 1. CONSTANTES PHYSIQUES
# ============================================================

AVOGADRO = 6.02214076e23  # atomes/mol

FRACTION_COMBUSTIBLE = 0.4563

# Densités atomiques des matériaux Pu-Am (atomes/cm3)
DENSITE_PUAM_INTERNE = 0.0675145e24
DENSITE_PUAM_EXTERNE = 0.0676348e24


# ============================================================
# 2. COMPOSITIONS ISOTOPIQUES DU PLUTONIUM
# ============================================================

# Fractions atomiques dans les matériaux Pu-Am.
# Les fractions Pu ne totalisent pas 1 car le matériau contient
# également de l'américium.

ISOTOPES_PU_INTERNE = {
    "Pu238": (0.0243540, 238.0495599),
    "Pu239": (0.5275800, 239.0521634),
    "Pu240": (0.2829810, 240.0538135),
    "Pu241": (0.0573185, 241.0568517),
    "Pu242": (0.0889200, 242.0587428),
}

ISOTOPES_PU_EXTERNE = {
    "Pu238": (0.0260690, 238.0495599),
    "Pu239": (0.5071160, 239.0521634),
    "Pu240": (0.2929760, 240.0538135),
    "Pu241": (0.0603818, 241.0568517),
    "Pu242": (0.0939790, 242.0587428),
}


# ============================================================
# 3. CALCUL DES VOLUMES GEOMETRIQUES
# ============================================================

def calculer_volumes_zones(parametres):
    """
    Calcule les volumes géométriques des zones interne et externe.

    Retourne les volumes en cm3.
    """

    r200 = float(parametres["rayon_200_cyl"])
    r300 = float(parametres["rayon_300_cyl"])

    z402 = float(parametres["haut_reflect_inf_402"])
    z403 = float(parametres["haut_coeur_int_403"])

    hauteur = z403 - z402

    if r300 <= 0 or r200 <= r300:
        raise ValueError("Géométrie radiale invalide.")

    if hauteur <= 0:
        raise ValueError("Hauteur active invalide.")

    volume_interne = np.pi * r300**2 * hauteur

    volume_externe = (
        np.pi * (r200**2 - r300**2) * hauteur
    )

    return volume_interne, volume_externe


# ============================================================
# 4. DENSITE ATOMIQUE EFFECTIVE DU PLUTONIUM
# ============================================================

def calculer_densites_pu(parametres):
    """
    Calcule les densités atomiques isotopiques du plutonium
    dans les mélanges homogénéisés des deux zones.

    Résultat : atomes/cm3.

    Dans les cartes mix :
    - le coefficient Pu-Am est divisé par 3 dans le combustible ;
    - le combustible représente 0.4563 du mélange de cœur.

    Les densités obtenues sont donc déjà effectives dans le cœur.
    """

    puam_interne = float(
        parametres["pu_am_tot_inner_fuel_13"]
    )

    puam_externe = float(
        parametres["pu_am_tot_outer_fuel_23"]
    )

    if not 0.0 <= puam_interne <= 1.0:
        raise ValueError("Composition Pu-Am interne invalide.")

    if not 0.0 <= puam_externe <= 1.0:
        raise ValueError("Composition Pu-Am externe invalide.")

    facteur_interne = (
        FRACTION_COMBUSTIBLE
        * puam_interne / 3.0
        * DENSITE_PUAM_INTERNE
    )

    facteur_externe = (
        FRACTION_COMBUSTIBLE
        * puam_externe / 3.0
        * DENSITE_PUAM_EXTERNE
    )

    densites_interne = {
        isotope: facteur_interne * fraction
        for isotope, (fraction, masse) in ISOTOPES_PU_INTERNE.items()
    }

    densites_externe = {
        isotope: facteur_externe * fraction
        for isotope, (fraction, masse) in ISOTOPES_PU_EXTERNE.items()
    }

    return densites_interne, densites_externe


# ============================================================
# 5. MASSE DE PLUTONIUM D'UNE ZONE
# ============================================================

def calculer_masse_pu_zone(volume_cm3, densites, isotopes):
    """
    Calcule la masse de plutonium d'une zone en kilogrammes.

    volume_cm3 : volume géométrique de la zone.
    densites : densités atomiques isotopiques en atomes/cm3.
    isotopes : fractions isotopiques et masses molaires.
    """

    masse_totale_kg = 0.0

    for isotope, (fraction, masse_molaire) in isotopes.items():

        densite_atomique = densites[isotope]

        nombre_atomes = densite_atomique * volume_cm3

        masse_kg = (
            nombre_atomes
            * masse_molaire
            / AVOGADRO
            / 1000.0
        )

        masse_totale_kg += masse_kg

    return masse_totale_kg


# ============================================================
# 6. MASSE TOTALE DE PLUTONIUM
# ============================================================

def calculer_masse_pu_totale(parametres):
    """
    Calcule les masses de plutonium interne, externe et totale.

    Retourne un dictionnaire de résultats en kg.
    """

    volume_interne, volume_externe = (
        calculer_volumes_zones(parametres)
    )

    densites_interne, densites_externe = (
        calculer_densites_pu(parametres)
    )

    masse_interne = calculer_masse_pu_zone(
        volume_interne,
        densites_interne,
        ISOTOPES_PU_INTERNE,
    )

    masse_externe = calculer_masse_pu_zone(
        volume_externe,
        densites_externe,
        ISOTOPES_PU_EXTERNE,
    )

    masse_totale = masse_interne + masse_externe

    return {
        "volume_interne_cm3": volume_interne,
        "volume_externe_cm3": volume_externe,
        "masse_pu_interne_kg": masse_interne,
        "masse_pu_externe_kg": masse_externe,
        "masse_pu_totale_kg": masse_totale,
    }


# ============================================================
# 7. FONCTION OBJECTIF
# ============================================================

def calculer_objectif(parametres):
    """
    Calcule :

        J = masse totale de Pu / puissance thermique

    Unité : kg Pu/MWth.
    """

    resultats = calculer_masse_pu_totale(parametres)

    puissance = calculer_puissance_thermique(parametres)

    if puissance <= 0:
        raise ValueError("Puissance thermique non positive.")

    objectif = (
        resultats["masse_pu_totale_kg"] / puissance
    )

    resultats["puissance_thermique_mwth"] = puissance
    resultats["objectif_kg_pu_par_mwth"] = objectif

    return resultats


# ============================================================
# 8. TEST DU CAS INITIAL
# ============================================================

if __name__ == "__main__":

    from lancer_serpent import construire_parametres

    parametres = construire_parametres()

    resultats = calculer_objectif(parametres)

    print("\n========== BILAN MASSE PLUTONIUM ==========")

    print(
        f"Volume interne : "
        f"{resultats['volume_interne_cm3']:.2f} cm3"
    )

    print(
        f"Volume externe : "
        f"{resultats['volume_externe_cm3']:.2f} cm3"
    )

    print(
        f"Masse Pu interne : "
        f"{resultats['masse_pu_interne_kg']:.2f} kg"
    )

    print(
        f"Masse Pu externe : "
        f"{resultats['masse_pu_externe_kg']:.2f} kg"
    )

    print(
        f"Masse Pu totale : "
        f"{resultats['masse_pu_totale_kg']:.2f} kg"
    )

    print(
        f"Puissance thermique : "
        f"{resultats['puissance_thermique_mwth']:.2f} MWth"
    )

    print(
        f"Objectif J : "
        f"{resultats['objectif_kg_pu_par_mwth']:.6f} "
        f"kg Pu/MWth"
    )

    print("===========================================\n")
