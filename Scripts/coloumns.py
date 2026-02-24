import pandas as pd
import os

folder_path = "Data"

for file in os.listdir(folder_path):
    if file.endswith(".csv"):
        file_path = os.path.join(folder_path, file)
        df = pd.read_csv(file_path)

        print("\n====================")
        print("File:", file)
        print("Columns:", df.columns.tolist())
