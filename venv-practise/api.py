import pandas as pd
import requests

genes = ["BRCA1", "BRCA2", "TP53", "EGFR", "MYC"]
rows = []

for symbol in genes:
    url = f"https://rest.ensembl.org/lookup/symbol/homo_sapiens/{symbol}"
    r = requests.get(url, headers={"Content-Type": "application/json"})
    r.raise_for_status()
    g = r.json()
    rows.append({"gene": symbol, "chromosome": g["seq_region_name"],
                 "length": g["end"] - g["start"] + 1})

df = pd.DataFrame(rows)
df.to_csv("results/genes.csv", index=False)     # save it! 💾