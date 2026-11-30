seqs <- read.csv("data/samples.csv")

summary(seqs)
png("results/length_distribution.png", width = 800, height = 600)
hist(seqs$length,
     main = "Sequence length distribution",
     xlab = "Length (bp)",
     col  = "darkred")
dev.off() 

plot(seqs$length, seqs$gc_content,  
     xlab = "Length", ylab = "GC",
     pch = 19, col = "darkgreen")
