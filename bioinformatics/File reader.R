setwd("~/Desktop")
# Read file
df <- read.delim("infernal_hit_result_all_bacteria.tsv", header = FALSE, skip = 2, stringsAsFactors = FALSE)

# Extract text after "!" + 3 spaces
df$species_full <- sub("^.*!\\s{3}", "", df[[1]])

# Extract only the first two words (Genus + species)
df$species <- sub("^([A-Za-z]+\\s+[a-z]+).*", "\\1", df$species_full)

# Save as Excel-readable CSV
write.csv(df["species"], "species_list.csv", row.names = FALSE)



