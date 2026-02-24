import pandas as pd

df = pd.read_csv(
    "Data/artist.csv",
    encoding="utf-8",
    engine="python"
)

print("Original rows:", len(df))

df.to_csv(
    "Data/artist_fixed.csv",
    index=False,
    lineterminator="\n"
)

print("Clean file created!")
