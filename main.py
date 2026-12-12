import serpentTools
import subprocess
import numpy as np 
from scipy.optimize import minimize 
from pathlib import Path
from lecture_parametres import lecture_parametres

# chemin des dossiers du projet
DOSSIER = Path(__file__).resolve().parent
TEMPLATES = DOSSIER / "00_serpent_inputs_templates"
INPUTS = DOSSIER / "01_serpent_inputs" 
OUTPUTS = DOSSIER / "02_serpent_outputs"
PARAMETRES_CSV = "oecde-aen-mox3-parametres-simu.csv"

# choix du template
TEMPLATE_PATH = TEMPLATES / "01_code_lounis.txt"
NOM_SIMU = "01_simu_lounis"

# dictionnaire contenant le nom des parametres en clés et les valeurs initiales correspondantes
dico_parametres = lecture_parametres(PARAMETRES_CSV) 
list_parametres = list(dico_parametres.keys())
list_valeurs_init = list(dico_parametres.values())

x0 = np.array(list_valeurs_init, dtype=float)

print("Nombre de paramètres :", len(list_parametres))
print("Paramètres :", list_parametres)
print("Valeurs initiales :", x0)
print("Dimension de x0 :", x0.shape)
print(list_parametres)
print(list_valeurs_init)
if len(x0) != 15:
    raise ValueError("Le vecteur initial doit contenir 15 paramètres.")


#============================================================================================================================================#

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





# remplace les paramètres du template par les valeurs choisies en argument et écrit un nouvel input à partir de ce template
def ecrire_input(list_param):
    template = TEMPLATE_PATH.read_text(encoding="utf-8")
    parametres = dict(zip(list_parametres, list_param))
    print(parametres) 
    contenu = template.format(**parametres) # cette ligne fait le lien entre les param en accolades du .txt et les param de la list python
    chemin = INPUTS / str(NOM_SIMU + ".inp")
    chemin.write_text(contenu, encoding="utf-8")
    return chemin

# déplace les fichiers outputs du dossier de l'input (SERPENT les envoie automatiquement
# dans le dossier du script input) vers le dossier 02_serpent_outputs
def output_files_moving():
    for file in INPUTS.iterdir():
        if file.name.endswith(".inp"):
            continue
        else:
            source = Path(file)
            destination = OUTPUTS / file.name
            source.rename(destination)

# lance une simulation en lançant les fonctions suivantes
# 1. ecriture d'un input serpent avec les parametres
# 2. lancement de la simu serpent avec module subprocess
# 3. rangement des outputs
# 4. lis et retourne keff
def simulation(list_parametres):
    inp = ecrire_input(list_parametres)
    subprocess.run(["/home/PROGS/SERPENT/sss", str(inp)], check=True, cwd=OUTPUTS)
    output_files_moving()
    r = serpentTools.read(OUTPUTS/str(NOM_SIMU+".inp_res.m"))
    return r.resdata["absKeff"][0]   # k-eff absolu : [moyenne, incertitude]

# définition de la fonction objective
def objectif(x, penalite=1e6):
    k = simulation(x)
    violation = max(0.0, 1.0-k)
    return penalite * violation**2

# valeurs initiales pour la simulation
x0 = np.array(list_valeurs_init)

# optimisation
# Définition des bornes des 15 paramètres
bounds = [
    (300, 350),       # rayon_100_hexxc
    (220, 260),       # rayon_200_cyl
    (160, 200),       # rayon_300_cyl
    (-180, -130),     # bas_absolu_z_400
    (130, 180),       # haut_absolu_z_405
    (-80, -50),       # haut_plenum_inf_401
    (-50, -20),       # haut_reflect_inf_402
    (50, 80),         # haut_coeur_int_403
    (65, 90),         # haut_plenum_sup_404
    (2, 2),           # O interne
    (0, 1),           # U interne
    (0, 1),           # Pu-Am interne
    (2, 2),           # O externe
    (0, 1),           # U externe
    (0, 1)            # Pu-Am externe
]

# Vérification des dimensions
assert len(x0) == 15
assert len(bounds) == 15

# Optimisation
res = minimize(
    objectif,
    x0,
    method="Nelder-Mead",
    bounds=bounds,
    options={
        "maxiter": 10,
        "maxfev": 15,
        "return_all": True,
        "adaptive": True,
        "xatol": 1e-6,
        "fatol": 1e-8,
    }
)

# résultats
print("Solution : ", res.x)
print("keff vaut : ", simulation(res.x))
print("Succès :", res.success, " - ", res.message)
   

