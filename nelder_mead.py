import numpy as np


def nelder_mead(
    fonction,
    x_initial,
    pas_initial=0.005,
    max_iterations=200,
    max_evaluations=500,
    xatol=1e-4,
    fatol=1e-5,
    callback=None,
):
    """
    Algorithme Nelder-Mead avec contrôle strict du budget
    d'évaluations de la fonction objectif.
    """

    alpha = 1.0
    gamma = 2.0
    rho = 0.5
    sigma = 0.5

    x_initial = np.asarray(x_initial, dtype=float)

    if x_initial.ndim != 1:
        raise ValueError("Le point initial doit être un vecteur.")

    if not np.all(np.isfinite(x_initial)):
        raise ValueError("Le point initial contient des valeurs invalides.")

    if np.any(x_initial < 0.0) or np.any(x_initial > 1.0):
        raise ValueError("Le point initial doit être compris entre 0 et 1.")

    if pas_initial <= 0:
        raise ValueError("Le pas initial doit être positif.")

    dimension = len(x_initial)

    if max_evaluations < dimension + 1:
        raise ValueError(
            f"Il faut au minimum {dimension + 1} évaluations "
            "pour construire le simplexe initial."
        )

    # Construction du simplexe initial
    simplexe = [x_initial.copy()]

    for i in range(dimension):
        point = x_initial.copy()

        if point[i] + pas_initial <= 1.0:
            point[i] += pas_initial
        else:
            point[i] -= pas_initial

        simplexe.append(point)

    simplexe = np.array(simplexe)

    # Évaluation initiale
    valeurs = np.array([
        fonction(point) for point in simplexe
    ])

    evaluations = dimension + 1
    iteration = 0
    convergence = False
    raison_arret = None

    while iteration < max_iterations:

        # Tri des points
        ordre = np.argsort(valeurs)
        simplexe = simplexe[ordre]
        valeurs = valeurs[ordre]

        meilleur = simplexe[0]
        pire = simplexe[-1]

        meilleure_valeur = valeurs[0]
        pire_valeur = valeurs[-1]

        # Vérification de la convergence
        ecart_x = np.max(np.abs(simplexe - meilleur))
        ecart_f = np.max(np.abs(valeurs - meilleure_valeur))

        if ecart_x < xatol and ecart_f < fatol:
            convergence = True
            raison_arret = "Convergence atteinte."
            break

        # Vérification du budget
        if evaluations >= max_evaluations:
            raison_arret = "Limite d'évaluations atteinte."
            break

        # Centroïde des meilleurs points
        centroide = np.mean(simplexe[:-1], axis=0)

        # Réflexion
        point_reflechi = np.clip(
            centroide + alpha * (centroide - pire),
            0.0,
            1.0
        )

        valeur_reflechie = fonction(point_reflechi)
        evaluations += 1

        # Cas 1 : réflexion meilleure que le meilleur point
        if valeur_reflechie < meilleure_valeur:

            if evaluations >= max_evaluations:
                simplexe[-1] = point_reflechi
                valeurs[-1] = valeur_reflechie
                raison_arret = "Limite d'évaluations atteinte après réflexion."
                break

            # Expansion
            point_etendu = np.clip(
                centroide + gamma * (point_reflechi - centroide),
                0.0,
                1.0
            )

            valeur_etendue = fonction(point_etendu)
            evaluations += 1

            if valeur_etendue < valeur_reflechie:
                simplexe[-1] = point_etendu
                valeurs[-1] = valeur_etendue
            else:
                simplexe[-1] = point_reflechi
                valeurs[-1] = valeur_reflechie

        # Cas 2 : réflexion acceptable
        elif valeur_reflechie < valeurs[-2]:

            simplexe[-1] = point_reflechi
            valeurs[-1] = valeur_reflechie

        # Cas 3 : contraction
        else:

            # Il faut une évaluation supplémentaire
            if evaluations >= max_evaluations:
                raison_arret = "Limite d'évaluations atteinte avant contraction."
                break

            if valeur_reflechie < pire_valeur:

                point_contracte = np.clip(
                    centroide + rho * (point_reflechi - centroide),
                    0.0,
                    1.0
                )

                valeur_contractee = fonction(point_contracte)
                evaluations += 1

                accepter = valeur_contractee <= valeur_reflechie

            else:

                point_contracte = np.clip(
                    centroide - rho * (centroide - pire),
                    0.0,
                    1.0
                )

                valeur_contractee = fonction(point_contracte)
                evaluations += 1

                accepter = valeur_contractee < pire_valeur

            if accepter:

                simplexe[-1] = point_contracte
                valeurs[-1] = valeur_contractee

            else:

                # Réduction du simplexe.
                # On ne commence que si le budget permet
                # d'évaluer tous les nouveaux sommets.

                evaluations_restantes = max_evaluations - evaluations

                if evaluations_restantes < dimension:
                    raison_arret = (
                        "Budget insuffisant pour effectuer une réduction complète "
                        f"du simplexe : {evaluations_restantes} évaluations restantes "
                        f"pour {dimension} nécessaires."
                    )
                    break

                meilleur = simplexe[0]

                for i in range(1, dimension + 1):

                    simplexe[i] = np.clip(
                        meilleur + sigma * (simplexe[i] - meilleur),
                        0.0,
                        1.0
                    )

                    valeurs[i] = fonction(simplexe[i])
                    evaluations += 1

        iteration += 1

        if callback is not None:
            callback(
                iteration,
                simplexe.copy(),
                valeurs.copy(),
                evaluations
            )

    # Tri final
    ordre = np.argsort(valeurs)
    simplexe = simplexe[ordre]
    valeurs = valeurs[ordre]

    return {
        "x": simplexe[0],
        "fun": valeurs[0],
        "nit": iteration,
        "nfev": evaluations,
        "success": convergence,
        "message": (
            raison_arret
            if raison_arret is not None
            else "Limite d'itérations atteinte."
        ),
        
    }