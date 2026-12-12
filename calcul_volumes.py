
import numpy as np


def calculer_volumes(parametres):
    """
    Calcule les volumes géométriques des zones interne et externe
    du cœur actif.

    Les dimensions sont en cm.
    Les volumes sont retournés en cm3.
    """

    R200 = parametres["rayon_200_cyl"]
    R300 = parametres["rayon_300_cyl"]

    Z402 = parametres["haut_reflect_inf_402"]
    Z403 = parametres["haut_coeur_int_403"]

    hauteur_active = Z403 - Z402

    V_interne = np.pi * R300**2 * hauteur_active

    V_externe = (
        np.pi * (R200**2 - R300**2) * hauteur_active
    )

    V_total = V_interne + V_externe

    return {
        "hauteur_active_cm": hauteur_active,
        "volume_interne_cm3": V_interne,
        "volume_externe_cm3": V_externe,
        "volume_total_cm3": V_total
    }
