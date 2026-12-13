from pathlib import Path
import subprocess
import serpentTools
import re
import sys


# ============================================================
# 1. CONFIGURATION
# ============================================================

SERPENT_EXE = Path("/home/PROGS/SERPENT/sss")

DOSSIER_TEMPLATE = Path("00_serpent_inputs_templates")
FICHIER_TEMPLATE = DOSSIER_TEMPLATE / "01_code_lounis.txt"

DOSSIER_OUTPUT = Path("output")

NOM_INPUT = "01_code_lounis.inp"

# Valeurs nominales du combustible
PARAMETRES = {
    "o_tot_inner_fuel_13": 2.0,
    "u_tot_inner_fuel_13": 0.837116,
    "pu_am_tot_inner_fuel_13": 0.162884,

    "o_tot_outer_fuel_23": 2.0,
    "u_tot_outer_fuel_23": 0.819945,
    "pu_am_tot_outer_fuel_23": 0.180055,
}


# ============================================================
# 2. PREPARATION DU FICHIER D'ENTREE
# ============================================================

def preparer_entree():

    if not FICHIER_TEMPLATE.exists():
        raise FileNotFoundError(
            f"Template introuvable : {FICHIER_TEMPLATE}"
        )

    DOSSIER_OUTPUT.mkdir(exist_ok=True)

    # Lecture du template
    texte = FICHIER_TEMPLATE.read_text(encoding="utf-8")

    # Remplacement des variables
    for nom, valeur in PARAMETRES.items():

        motif = "{" + nom + "}"

        if motif not in texte:
            raise ValueError(
                f"Variable absente du template : {nom}"
            )

        texte = texte.replace(motif, f"{valeur:.12g}")

    # Vérification qu'aucune variable ne reste
    variables_restantes = re.findall(r"\{.*?\}", texte)

    if variables_restantes:
        raise ValueError(
            f"Variables non remplacées : {variables_restantes}"
        )

    # Ecriture du fichier final
    fichier_input = DOSSIER_OUTPUT / NOM_INPUT

    fichier_input.write_text(
        texte,
        encoding="utf-8"
    )

    print("Fichier SERPENT préparé :", fichier_input)

    return fichier_input


# ============================================================
# 3. LANCEMENT DE SERPENT
# ============================================================

def lancer_calcul(fichier_input):

    if not SERPENT_EXE.exists():
        raise FileNotFoundError(
            f"Exécutable SERPENT introuvable : {SERPENT_EXE}"
        )

    fichier_log = DOSSIER_OUTPUT / "serpent.log"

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
# 4. EXTRACTION DE KEFF AVEC SERPENTTOOLS
# ============================================================

def extraire_keff():

    fichier_resultat = (
        DOSSIER_OUTPUT / "01_code_lounis.inp_res.m"
    )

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
# 5. PROGRAMME PRINCIPAL
# ============================================================

def main():

    print("======================================")
    print(" LANCEMENT SERPENT - MODE NOMINAL")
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
