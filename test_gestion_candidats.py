import numpy as np

from gestion_candidats import (
    VALEURS_INITIALES,
    NOMS_VARIABLES,
    normaliser_vecteur,
    denormaliser_vecteur,
    verifier_admissibilite_geometrique,
    evaluer_candidat_physique,
    fonction_objectif_normalisee,
)


# Construction du point nominal
x_initial = np.array([
    VALEURS_INITIALES[nom]
    for nom in NOMS_VARIABLES
])

# Normalisation
u_initial = normaliser_vecteur(x_initial)

# Vérification de la transformation inverse
x_reconstruit = denormaliser_vecteur(u_initial)

print("\n========== TEST DU RACCORDEMENT ==========")

print("Point physique initial :")
print(x_initial)

print("\nPoint normalisé :")
print(u_initial)

print("\nErreur de reconstruction :")
print(np.max(np.abs(x_initial - x_reconstruit)))

print("\nGéométrie admissible :")
print(verifier_admissibilite_geometrique(x_initial))

print("\nLancement de la première évaluation SERPENT nominale...")

resultat_1 = evaluer_candidat_physique(x_initial)

print("\nDeuxième évaluation du même candidat (test du cache)...")

resultat_2 = evaluer_candidat_physique(x_initial)

print("\nÉvaluation de la fonction objectif :")

objectif = fonction_objectif_normalisee(u_initial)

print("\nObjectif pénalisé :", objectif)

print("==========================================")
