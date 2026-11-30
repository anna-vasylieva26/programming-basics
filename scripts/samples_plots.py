import matplotlib.pyplot as plt
import pandas as pd

df = pd.read_csv("data/samples.csv")
#first plot
fig, ax = plt.subplots()
ax.hist(df["gc_content"], bins=6)
ax.set_xlabel("GC content")
ax.set_ylabel("Number of samples")
ax.set_title("Histogram of GC content")
fig.savefig("results/gc_hist.png")
plt.show()
#second plot
mean_gc = df.groupby("organism")["gc_content"].mean()
fig, ax = plt.subplots()
ax.bar(mean_gc.index, mean_gc.values)
ax.set_xlabel("Organism")
ax.set_ylabel("Mean GC content")
ax.set_title("Bar chart of mean GC content by organism")
fig.savefig("results/gc_per_organism.png")
plt.show()
#third plot
fig, ax = plt.subplots()
ax.scatter(df["length"], df["gc_content"])
ax.set_xlabel("length")
ax.set_ylabel("GC contetn")
ax.set_title("Scatter plot of length vs GC")
fig.savefig("results/length_vs_gc.png")
plt.show()