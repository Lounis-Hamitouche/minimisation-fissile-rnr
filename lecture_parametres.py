
import pandas as pd

def lecture_parametres(chemin):

    df_brut = pd.read_csv(
        chemin,
        sep=",",
        header=2,
        encoding="utf-8",
        dtype=str
    )

    df = df_brut.iloc[:, 1:]
    df = df.iloc[0]

    # Conversion des virgules décimales en points
    df = df.str.replace(",", ".", regex=False)

    # Conversion des chaînes de caractères en nombres
    df = pd.to_numeric(df)

    return df.to_dict()
