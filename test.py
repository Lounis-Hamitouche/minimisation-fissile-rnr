
import serpentTools
import subprocess
import numpy as np
from scipy.optimize import minimize
from pathlib import Path
from lecture_parametres import lecture_parametres

# Chemin du projet
DOSSIER = Path(__file__).resolve().parent

TEMPLATES = DOSSIER / "00_serpent_inputs_templates"
INPUTS = DOSSIER / "01_serpent_inputs"
OUTPUTS = DOSSIER / "02_serpent_outputs"

PARAMETRES_CSV = DOSSIER / "oecde-aen-mox3-parametres-simu.csv"

TEMPLATE_PATH = TEMPLATES / "01_code_lounis.txt"
NOM_SIMU = "01_simu_lounis"

# Lecture des paramètres
dico_parametres = lecture_parametres(PARAMETRES_CSV)

list_parametres = list(dico_parametres.keys())
list_valeurs_init = list(dico_parametres.values())

x0 = np.array(list_valeurs_init, dtype=float)

# Vérifications
print("Nombre de paramètres :", len(list_parametres))
print("Paramètres :", list_parametres)
print("Valeurs initiales :", x0)
print("Dimension de x0 :", x0.shape)

if len(x0) != 15:
    raise ValueError("Le vecteur initial doit contenir 15 paramètres.")

dico_parametres = lecture_parametres(PARAMETRES_CSV)

noms_parametres = list(dico_parametres.keys())
valeurs_initiales = list(dico_parametres.values())

def construire_parametres(x):
    """
    Transforme les 11 variables indépendantes en 15 paramètres
    utilisables dans le template SERPENT.
    """

    parametres = {}

    # 9 paramètres géométriques
    for i in range(9):
        parametres[noms_parametres[i]] = x[i]

    # Composition interne
    parametres["o_tot_inner_fuel_13"] = 2.0
    parametres["pu_am_tot_inner_fuel_13"] = x[9]
    parametres["u_tot_inner_fuel_13"] = 1.0 - x[9]

    # Composition externe
    parametres["o_tot_outer_fuel_23"] = 2.0
    parametres["pu_am_tot_outer_fuel_23"] = x[10]
    parametres["u_tot_outer_fuel_23"] = 1.0 - x[10]

    return parametres

x0 = np.array([
    *list(dico_parametres.values())[:9],
    dico_parametres["pu_am_tot_inner_fuel_13"],
    dico_parametres["pu_am_tot_outer_fuel_23"]
], dtype=float)

print("Nombre de variables indépendantes :", len(x0))
print("Vecteur initial :", x0)

parametres_initiaux = construire_parametres(x0)

print("Nombre de paramètres du template :", len(parametres_initiaux))
print(parametres_initiaux)

def verifier_geometrie(parametres):

    # Dimensions radiales
    R100 = parametres["rayon_100_hexxc"]
    R200 = parametres["rayon_200_cyl"]
    R300 = parametres["rayon_300_cyl"]

    # Positions axiales
    Z400 = parametres["bas_absolu_z_400"]
    Z401 = parametres["haut_plenum_inf_401"]
    Z402 = parametres["haut_reflect_inf_402"]
    Z403 = parametres["haut_coeur_int_403"]
    Z404 = parametres["haut_plenum_sup_404"]
    Z405 = parametres["haut_absolu_z_405"]

    contraintes_radiales = (
        0 < R300 < R200 < R100
    )

    contraintes_axiales = (
        Z400 < Z401 < Z402 < Z403 < Z404 < Z405
    )

    return contraintes_radiales and contraintes_axiales

parametres_initiaux = construire_parametres(x0)

print(
    "Géométrie initiale valide :",
    verifier_geometrie(parametres_initiaux)
)

import numpy as np

def calculer_volumes(parametres):

    R200 = parametres["rayon_200_cyl"]
    R300 = parametres["rayon_300_cyl"]

    Z402 = parametres["haut_reflect_inf_402"]
    Z403 = parametres["haut_coeur_int_403"]

    hauteur_active = Z403 - Z402

    V_interne = np.pi * R300**2 * hauteur_active

    V_externe = np.pi * (R200**2 - R300**2) * hauteur_active

    V_total = V_interne + V_externe

    return {
        "hauteur_active_cm": hauteur_active,
        "volume_interne_cm3": V_interne,
        "volume_externe_cm3": V_externe,
        "volume_total_cm3": V_total
    }

volumes = calculer_volumes(parametres_initiaux)

for nom, valeur in volumes.items():
    print(f"{nom} : {valeur:.2f}")

print("Volume total en m3 :", volumes["volume_total_cm3"] / 1e6)

def calculer_volume_reacteur(parametres):

    R200 = parametres["rayon_200_cyl"]

    Z400 = parametres["bas_absolu_z_400"]
    Z405 = parametres["haut_absolu_z_405"]

    hauteur_totale = Z405 - Z400

    volume = np.pi * R200**2 * hauteur_totale

    return {
        "hauteur_totale_cm": hauteur_totale,
        "volume_reacteur_cm3": volume,
        "volume_reacteur_m3": volume / 1e6
    }

volume_reacteur = calculer_volume_reacteur(parametres_initiaux)

for nom, valeur in volume_reacteur.items():
    print(f"{nom} : {valeur:.4f}")


from calcul_masse_pu import calculer_masse_totale_pu

resultats_pu = calculer_masse_totale_pu(
    dico_parametres
)

print("\n--- Masse de plutonium ---")

for nom, valeur in resultats_pu.items():
    print(f"{nom} : {valeur:.2f}")

