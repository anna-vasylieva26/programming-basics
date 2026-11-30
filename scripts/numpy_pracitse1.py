import numpy as np
import pandas as pd

df = pd.read_csv('data/samples.csv')
length = df["length"].to_numpy()
print(np.mean(length))
print(np.median(length))
print(np.std(length))

length_kb = length / 1000
print(length_kb)
print((length > 1000).sum())
#The mean is bigger than the median, so the distribution is right skewed.
print(np.percentile(length, 90)) #gives a 90th percentile of the length data
