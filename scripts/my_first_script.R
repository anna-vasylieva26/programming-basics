lengths <- c(120, 85, 300, 42, 345, 122)
mean(lengths)
max(lengths)
sort(lengths)
lengths[lengths > 100]

information <- data.frame(
  name = c("seq1", "seq2", "seq3", "seq4", "seq5", "seq6"),
  lengths = c(22, 14, 56, 43, 44, 18),
  gc = c(0.23, 0.5, 0.46, 0.35, 0.345, 0.56)
)
information$gc_percentage <- information$gc * 100

information[information$gc_percentage > 50, ]
summary(information)