install.packages("tidyverse")   # once, in the Console (takes a few minutes ☕)
library(tidyverse)              # at the top of every script: loads them all

seqs <- read.csv("data/samples.csv")
seqs |>
  filter(organism == "Mus musculus") |>
  select(sample, length)
seqs |> slice_max(gc_content, n=3)
seqs <- seqs |>
  mutate(length_kb = length/1000)
seqs |> arrange(desc(length_kb))

seqs |>
  group_by(organism) |>
  summarise(n_samples = n(),
            gc_mean = mean(gc_content),
            mean_length = mean(length))
seqs |>
  group_by(length>1000) |>
  summarise(n_samples = n())