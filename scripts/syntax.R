dna <- "atgcgcattagcggataa"
dna <- toupper(dna)
print(dna)
nchar(dna)
substr(dna, 1, 3)
substr(dna, 16, 18)
grepl("TAA", dna)
gc_count <- nchar(gsub("[^GC]", "", dna))
print(nchar(gsub("[^GC]", "", dna)))
gc <- gc_count / nchar(dna)
print(gc)
cat("The gc content is", gc, "!\n")
cat("The length of", dna, "is", nchar(dna), "bp\n")

bases <- strsplit(dna, "")[[1]]
sum(bases %in% c("G", "C")) / nchar(dna)