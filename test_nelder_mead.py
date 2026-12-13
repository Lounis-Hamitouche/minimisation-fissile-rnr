import numpy as np

from nelder_mead import nelder_mead


def fonction_test(x):

    cible = np.array([0.3, 0.7, 0.5])

    return np.sum((x - cible)**2)


resultat = nelder_mead(
    fonction=fonction_test,
    x_initial=np.array([0.8, 0.2, 0.9]),
    pas_initial=0.05,
    max_iterations=500,
    max_evaluations=2000,
)

print("\n========== TEST NELDER-MEAD ==========")

print("Point optimal :", resultat["x"])
print("Valeur minimale :", resultat["fun"])
print("Iterations :", resultat["nit"])
print("Evaluations :", resultat["nfev"])
print("Convergence :", resultat["success"])
print("Message :", resultat["message"])

print("======================================")
