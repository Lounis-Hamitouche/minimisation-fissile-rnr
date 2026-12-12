from calcul_volumes import calculer_volumes
import numpy as np

# Constante physique
MASSE_ATOMIQUE_U_G = 1.66053906660e-24

# Fractions volumiques des mélanges SERPENT
F_COMBUSTIBLE_COEUR = 0.4563

# Densités atomiques des matériaux Pu-Am (atomes/cm3)
DENSITE_IN = 0.0675145e24
DENSITE_OUT = 0.0676348e24

# Fractions atomiques des isotopes de plutonium
ISOTOPES_PU_IN = {
    238: 0.0243540,
    239: 0.527580,
    240: 0.282981,
    241: 0.0573185,
    242: 0.0889200,
}

ISOTOPES_PU_OUT = {
    238: 0.0260690,
    239: 0.507116,
    240: 0.292976,
    241: 0.0603818,
    242: 0.0939790,
}


def calculer_masse_pu_zone(
    volume_cm3,
    fraction_puam,
    densite_atomique,
    isotopes_pu
):
    """
    Calcule la masse de plutonium pur dans une zone.
    Résultat en kg.
    """

    # Fraction du matériau Pu-Am dans le mélange combustible
    fraction_puam_combustible = fraction_puam / 3.0

    # Somme des masses atomiques pondérées des isotopes Pu
    somme_masses = sum(
        A * fraction
        for A, fraction in isotopes_pu.items()
    )

    masse_g = (
        volume_cm3
        * F_COMBUSTIBLE_COEUR
        * fraction_puam_combustible
        * densite_atomique
        * somme_masses
        * MASSE_ATOMIQUE_U_G
    )

    return masse_g / 1000.0


def calculer_masse_totale_pu(parametres):
    """
    Calcule la masse totale de plutonium du cœur,
    en kg, ainsi que sa valeur en kg/GWe.
    """

    volumes = calculer_volumes(parametres)

    masse_pu_interne = calculer_masse_pu_zone(
        volume_cm3=volumes["volume_interne_cm3"],
        fraction_puam=parametres["pu_am_tot_inner_fuel_13"],
        densite_atomique=DENSITE_IN,
        isotopes_pu=ISOTOPES_PU_IN
    )

    masse_pu_externe = calculer_masse_pu_zone(
        volume_cm3=volumes["volume_externe_cm3"],
        fraction_puam=parametres["pu_am_tot_outer_fuel_23"],
        densite_atomique=DENSITE_OUT,
        isotopes_pu=ISOTOPES_PU_OUT
    )

    masse_totale = masse_pu_interne + masse_pu_externe

    puissance_electrique_gwe = 1.2

    return {
        "masse_pu_interne_kg": masse_pu_interne,
        "masse_pu_externe_kg": masse_pu_externe,
        "masse_pu_totale_kg": masse_totale,
        "masse_pu_kg_par_gwe": masse_totale / puissance_electrique_gwe
    }
