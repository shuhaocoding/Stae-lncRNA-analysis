library(readxl)
setwd("~/Desktop")
df <- read_excel("Stae_ActD_CNS_st.xlsx")

# Assuming data contains columns: time, RNA_level, genotype, subject_id
anova_model <- aov(RNA_level ~ genotype * time + Error(subject_id/time), data = df)

# View the ANOVA table
summary(anova_model)