import numpy as np
from nelder_mead import nelder_mead

compteur = 0

def fonction_constante(x):
    return 1.0

def fonction_test(x):
    global compteur
    compteur += 1

    return np.sum((x - 0.5) ** 2)


x_initial = np.full(11, 0.5)

'''
resultat = nelder_mead(
    fonction=fonction_test,
    x_initial=x_initial,
    pas_initial=0.005,
    max_iterations=200,
    max_evaluations=20,
)

print("\n========== TEST DU BUDGET ==========")
print("Nombre d'évaluations :", resultat["nfev"])
print("Compteur réel        :", compteur)
print("Valeur minimale      :", resultat["fun"])
print("Convergence          :", resultat["success"])
print("Message              :", resultat["message"])
print("===================================")

assert compteur <= 20
assert resultat["nfev"] <= 20
'''
resultat = nelder_mead(
    fonction=fonction_constante,
    x_initial=np.full(11, 0.5),
    pas_initial=0.005,
    max_iterations=200,
    max_evaluations=20,
)

print("\n========== TEST RÉDUCTION ==========")
print("Nombre d'évaluations :", resultat["nfev"])
print("Itérations           :", resultat["nit"])
print("Convergence          :", resultat["success"])
print("Message              :", resultat["message"])
print("====================================")
