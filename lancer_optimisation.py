import numpy as np

from nelder_mead import nelder_mead

from gestion_candidats import (
    VALEURS_INITIALES,
    normaliser_vecteur,
    fonction_objectif_normalisee,
    NOMS_VARIABLES,
)

def main():
        
    # ============================================================
    # PARAMÈTRES DE L'OPTIMISATION
    # ============================================================

    PAS_INITIAL = 0.005

    MAX_ITERATIONS = 200

    # Premier essai exploratoire uniquement
    MAX_EVALUATIONS = 20

    XATOL = 1e-4
    FATOL = 1e-5


    # ============================================================
    # POINT INITIAL
    # ============================================================

    x_physique_initial = np.array([
        VALEURS_INITIALES[nom]
        for nom in NOMS_VARIABLES
    ])

    u_initial = normaliser_vecteur(x_physique_initial)


    # ============================================================
    # AFFICHAGE INITIAL
    # ============================================================

    print("\n============================================")
    print("       OPTIMISATION MOX - NELDER-MEAD")
    print("============================================")

    print("\nNombre de variables :", len(NOMS_VARIABLES))
    print("Budget maximal      :", MAX_EVALUATIONS)

    print("\nPoint physique initial :")

    for nom, valeur in zip(NOMS_VARIABLES, x_physique_initial):
        print(f"{nom:35s} = {valeur:.8f}")

    print("\nPoint normalisé initial :")
    print(u_initial)


    # ============================================================
    # FONCTION DE SUIVI
    # ============================================================

    def afficher_progression(iteration, simplexe, valeurs, evaluations):

        meilleur_indice = np.argmin(valeurs)

        meilleure_valeur = valeurs[meilleur_indice]

        print("\n--------------------------------------------")
        print(f"Itération             : {iteration}")
        print(f"Évaluations effectuées: {evaluations}")
        print(f"Meilleur objectif     : {meilleure_valeur:.8f}")
        print("--------------------------------------------")


    # ============================================================
    # LANCEMENT DE L'OPTIMISATION
    # ============================================================

    print("\nDébut de l'optimisation...")
    print("SERPENT sera exécuté séquentiellement.")
    print("============================================\n")

    resultat = nelder_mead(
        fonction=fonction_objectif_normalisee,
        x_initial=u_initial,
        pas_initial=PAS_INITIAL,
        max_iterations=MAX_ITERATIONS,
        max_evaluations=MAX_EVALUATIONS,
        xatol=XATOL,
        fatol=FATOL,
        callback=afficher_progression,
    )


    # ============================================================
    # RÉSULTATS
    # ============================================================

    u_optimal = resultat["x"]

    x_physique_optimal = np.array([
        u_optimal[i] * (borne_sup - borne_inf) + borne_inf
        for i, (borne_inf, borne_sup) in enumerate(
            __import__("gestion_candidats").BORNES
        )
    ])

    print("\n============================================")
    print("           RÉSULTATS FINAUX")
    print("============================================")

    print("Convergence :", resultat["success"])
    print("Message     :", resultat["message"])
    print("Itérations  :", resultat["nit"])
    print("Évaluations :", resultat["nfev"])

    print("\nMeilleur objectif pénalisé :")
    print(f"{resultat['fun']:.8f} kg Pu/MWth")

    print("\nMeilleur candidat physique :")

    for nom, valeur in zip(NOMS_VARIABLES, x_physique_optimal):
        print(f"{nom:35s} = {valeur:.8f}")

    print("\n============================================")

if __name__ == "__main__":
    main()
