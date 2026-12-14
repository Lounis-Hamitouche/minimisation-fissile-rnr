from pathlib import Path
import subprocess
import serpentTools
import re
import sys
import os



# ============================================================
# 1. CONFIGURATION
# ============================================================

SERPENT_EXE = Path("/home/PROGS/SERPENT/sss")

DOSSIER_TEMPLATE = Path("00_serpent_inputs_templates")
FICHIER_TEMPLATE = DOSSIER_TEMPLATE / "01_code_lounis.txt"

DOSSIER_OUTPUT = Path("output")

NOM_INPUT = "01_code_lounis.inp"
NOM_RESULTAT = "01_code_lounis.inp_res.m"


# ============================================================
# 2. VARIABLES INDEPENDANTES (11 VARIABLES)
# ============================================================

VARIABLES = {

    # Géométrie radiale
    "rayon_100_hexxc": 328.92,
    "rayon_200_cyl": 241.30,
    "rayon_300_cyl": 183.42,

    # Géométrie axiale
    "bas_absolu_z_400": -155.58,
    "haut_absolu_z_405": 155.58,
    "haut_plenum_inf_401": -65.67,
    "haut_reflect_inf_402": -35.50,
    "haut_coeur_int_403": 65.06,
    "haut_plenum_sup_404": 75.11,

    # Compositions indépendantes
    "pu_am_tot_inner_fuel_13": 0.162884,
    "pu_am_tot_outer_fuel_23": 0.180055,
}


# ============================================================
# 3. CONSTRUCTION DES 15 PARAMETRES DU TEMPLATE
# ============================================================

def construire_parametres(variables_independantes=None):
    """
    Construit les 15 paramètres du template SERPENT.

    Si un dictionnaire est fourni, ses 11 variables remplacent
    les valeurs nominales. Sinon, les valeurs nominales sont utilisées.
    """

    p = VARIABLES.copy()

    if variables_independantes is not None:
        p.update(variables_independantes)

    # Oxygène fixé
    p["o_tot_inner_fuel_13"] = 2.0
    p["o_tot_outer_fuel_23"] = 2.0

    # Uranium calculé automatiquement
    p["u_tot_inner_fuel_13"] = (
        1.0 - p["pu_am_tot_inner_fuel_13"]
    )

    p["u_tot_outer_fuel_23"] = (
        1.0 - p["pu_am_tot_outer_fuel_23"]
    )

    return p


# ============================================================
# 4. VALIDATION DES PARAMETRES
# ============================================================

def verifier_parametres(p):

    # Vérification des rayons
    if not (
        p["rayon_100_hexxc"]
        > p["rayon_200_cyl"]
        > p["rayon_300_cyl"]
        > 0
    ):
        raise ValueError(
            "Géométrie radiale invalide : "
            "il faut R100 > R200 > R300 > 0."
        )

    # Vérification de l'ordre des plans axiaux
    plans = [
        p["bas_absolu_z_400"],
        p["haut_plenum_inf_401"],
        p["haut_reflect_inf_402"],
        p["haut_coeur_int_403"],
        p["haut_plenum_sup_404"],
        p["haut_absolu_z_405"],
    ]

    if not all(
        plans[i] < plans[i + 1]
        for i in range(len(plans) - 1)
    ):
        raise ValueError(
            "Géométrie axiale invalide : "
            "les plans doivent être strictement croissants."
        )

    # Vérification des teneurs en Pu-Am
    for nom in [
        "pu_am_tot_inner_fuel_13",
        "pu_am_tot_outer_fuel_23"
    ]:

        valeur = p[nom]

        if not 0.0 <= valeur <= 1.0:
            raise ValueError(
                f"Teneur invalide pour {nom} : {valeur}"
            )

    print("Vérification des paramètres : OK")


# ============================================================
# 5. PREPARATION DU FICHIER D'ENTREE
# ============================================================

def preparer_entree(variables_independantes=None):

    if not FICHIER_TEMPLATE.exists():
        raise FileNotFoundError(
            f"Template introuvable : {FICHIER_TEMPLATE}"
        )

    DOSSIER_OUTPUT.mkdir(exist_ok=True)

    # Construction des 15 paramètres
    parametres = construire_parametres(variables_independantes)

    # Validation
    verifier_parametres(parametres)

    # Lecture du template
    texte = FICHIER_TEMPLATE.read_text(encoding="utf-8")

    # Remplacement des variables
    for nom, valeur in parametres.items():

        motif = "{" + nom + "}"

        if motif not in texte:
            raise ValueError(
                f"Variable absente du template : {nom}"
            )

        texte = texte.replace(
            motif,
            f"{valeur:.12g}"
        )

    # Vérification des variables restantes
    variables_restantes = re.findall(
        r"\{.*?\}",
        texte
    )

    if variables_restantes:
        raise ValueError(
            f"Variables non remplacées : {variables_restantes}"
        )

    # Écriture du fichier final
    fichier_input = DOSSIER_OUTPUT / NOM_INPUT

    fichier_input.write_text(
        texte,
        encoding="utf-8"
    )

    print("\nFichier SERPENT préparé :", fichier_input)

    print("\nParamètres transmis à SERPENT :")

    for nom, valeur in parametres.items():
        print(f"{nom:35s} = {valeur}")

    return fichier_input


# ============================================================
# 6. LANCEMENT DE SERPENT
# ============================================================

def lancer_calcul(fichier_input):

    if not SERPENT_EXE.exists():
        raise FileNotFoundError(
            f"Exécutable SERPENT introuvable : {SERPENT_EXE}"
        )

    fichier_log = DOSSIER_OUTPUT / "serpent.log"

    # Supprimer l'ancien résultat avant chaque simulation
    fichier_resultat = DOSSIER_OUTPUT / NOM_RESULTAT

    if fichier_resultat.exists():
        fichier_resultat.unlink()
        print("Ancien résultat supprimé.")

    commande = [
        str(SERPENT_EXE),
        str(fichier_input.resolve())
    ]

    print("\nLancement de SERPENT...")
    print("Commande :", " ".join(commande))

    with open(fichier_log, "w") as log:

        resultat = subprocess.run(
            commande,
            cwd=DOSSIER_OUTPUT.resolve(),
            stdout=log,
            stderr=subprocess.STDOUT,
            text=True
        )

    print("Code retour SERPENT :", resultat.returncode)

    if resultat.returncode != 0:
        raise RuntimeError(
            "SERPENT a rencontré une erreur. "
            f"Consulter : {fichier_log}"
        )

    print("Calcul SERPENT terminé.")

    return fichier_log


# ============================================================
# 7. EXTRACTION DE KEFF AVEC SERPENTTOOLS
# ============================================================

def extraire_keff():

    fichier_resultat = DOSSIER_OUTPUT / NOM_RESULTAT

    if not fichier_resultat.exists():
        raise FileNotFoundError(
            f"Fichier résultat introuvable : {fichier_resultat}"
        )

    print("\nLecture des résultats avec serpentTools...")

    resultats = serpentTools.read(str(fichier_resultat))

    if "absKeff" not in resultats.resdata:
        raise KeyError(
            "La variable absKeff est absente du fichier résultat."
        )

    keff_data = resultats.resdata["absKeff"]

    keff = float(keff_data[0])
    incertitude = float(keff_data[1])

    print("\n========== RESULTATS ==========")
    print(f"keff moyen       : {keff:.8f}")
    print(f"Incertitude      : {incertitude:.8f}")
    print("================================")

    return keff, incertitude


# ============================================================
# 8. PROGRAMME PRINCIPAL
# ============================================================

def main():

    print("======================================")
    print(" SERPENT - GEOMETRIE ET COMPOSITION")
    print("======================================")

    fichier_input = preparer_entree()

    lancer_calcul(fichier_input)

    keff, incertitude = extraire_keff()

    print("\nSimulation terminée avec succès.")

    return keff, incertitude


if __name__ == "__main__":

    try:
        main()

    except Exception as erreur:

        print("\nERREUR :", erreur)
        sys.exit(1)