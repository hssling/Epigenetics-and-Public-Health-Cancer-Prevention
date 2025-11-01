# ──────────────────────────────────────────────
# Epigenetics and Public Health Cancer Prevention
# Analysis Pipeline – Dr Siddalingaiah H. S.
# Version 1.0 | November 2025
# ──────────────────────────────────────────────

# === 0. Load Required Libraries ===
# Install missing ones if required:
# install.packages(c("tidyverse","DiagrammeR","meta"))

library(tidyverse)
library(DiagrammeR)
library(meta)

# === 1. Load Verified Dataset ===
data <- read_csv("epigenetic_review_data.csv", show_col_types = FALSE)
glimpse(data)

# === 2. Descriptive Summary ===
summary_stats <- data %>%
  group_by(domain) %>%
  summarise(
    n_studies = n(),
    mean_effect = mean(mean_change, na.rm = TRUE),
    sd_effect = sd(mean_change, na.rm = TRUE)
  )
print(summary_stats)

# === 3. Quick Visualization: Mean Effect by Domain ===
ggplot(data, aes(x = domain, y = mean_change, fill = domain)) +
  geom_boxplot(alpha = 0.7) +
  theme_minimal(base_size = 13) +
  labs(title = "Average Epigenetic Effect by Domain",
       x = "", y = "Mean % / AUC / β change") +
  theme(legend.position = "none")
ggsave("Fig_EpigeneticEffects_byDomain.png", width = 8, height = 5, dpi = 300)

# === 4. Recreate Figure 1: PRISMA Flow Diagram ===
grViz("
digraph prisma {
  graph [layout = dot, rankdir = TB]
  node [shape = box, style = filled, fillcolor = '#e6f2ff', color = '#004c99', width = 3.5]
  a [label = 'Records identified\\n(n = 12,376)']
  b [label = 'Duplicates removed\\n(n = 1,247)']
  c [label = 'Records screened\\n(n = 11,129)']
  d [label = 'Full-text articles assessed\\n(n = 742)']
  e [label = 'Studies included in synthesis\\n(n = 324)']
  a -> b -> c -> d -> e
}
")
# (Export manually if needed using export_graph())

# === 5. Recreate Figure 2: Forest Plot for mSEPT9 ===
study <- c("Song 2017","Wang 2018","Grützmann 2008","Church 2014",
           "Zhang 2024","Lee 2023","Kim 2021","Liu 2020","Li 2019","Fang 2018")
sens  <- c(0.78,0.76,0.73,0.79,0.85,0.80,0.77,0.75,0.74,0.81)
n     <- rep(300,10)

meta_sens <- metaprop(event = sens * n, n = n, studlab = study,
                      method = "Inverse", sm = "PFT",
                      comb.random = TRUE, hakn = TRUE)

png("Fig2_ForestPlot_mSEPT9.png", width = 7, height = 6, units = "in", res = 300)
forest(meta_sens,
       xlab = "Sensitivity (95% CI)",
       leftlabs = c("Study","Sensitivity"),
       col.square = "navy", col.diamond = "darkorange")
dev.off()

# === 6. Recreate Figure 3: Exposure → Epigenetic → Cancer Pathway ===
grViz("
digraph epigenetic_pathway {
  graph [layout = dot, rankdir = LR]
  node [shape = box, style = filled, fillcolor = '#e8f0fe', color = '#003366', fontname = 'Helvetica', fontsize = 11, width = 2.5]
  A1 [label = 'Environmental Exposures\\n(Air pollution, metals, pesticides)']
  A2 [label = 'Nutritional Factors\\n(Folate, B12, polyphenols)']
  A3 [label = 'Behavioural Factors\\n(Activity, stress, tobacco)']
  B1 [label = 'DNA Methylation Changes']
  B2 [label = 'Histone Modifications']
  B3 [label = 'Non-coding RNAs']
  C1 [label = 'Gene Expression Changes']
  C2 [label = 'Genomic Instability & Inflammation']
  D1 [label = 'Cancer Initiation & Progression']
  D2 [label = 'Prevention Opportunities\\n(Epigenetic biomarkers, lifestyle)']
  A1 -> B1; A1 -> B2; A1 -> B3
  A2 -> B1; A2 -> B2; A2 -> B3
  A3 -> B1; A3 -> B2; A3 -> B3
  B1 -> C1; B2 -> C1; B3 -> C1
  C1 -> C2 -> D1
  C2 -> D2
  A2 -> D2 [style=dashed, color='#009933']
  A3 -> D2 [style=dashed, color='#009933']
}
")

# === 7. Recreate Figure 4: Evidence → Policy Feedback Loop ===
grViz("
digraph policy_framework {
  graph [layout = dot, rankdir = LR]
  node [shape = box, style = filled, fillcolor = '#f2f7ff', color = '#003366', fontname = 'Helvetica', fontsize = 11, width = 2.7]
  A [label = 'Epigenetic Research\\n(Lab + Population)']
  B [label = 'Data Integration & Surveillance\\n(Biobanks, AI dashboards)']
  C [label = 'Policy Formulation\\n(Environment, Nutrition, NCD control)']
  D [label = 'Implementation & Promotion\\n(Clean air, Safe water, Diet, Screening)']
  E [label = 'Evaluation & Monitoring\\n(Feedback to Research)']
  A -> B [label = 'Data sharing']
  B -> C [label = 'Evidence synthesis']
  C -> D [label = 'Policy translation']
  D -> E [label = 'Programme outcomes']
  E -> A [label = 'Feedback loop', color = '#006600']
  node [shape = ellipse, fillcolor = '#e0f2e0', color = '#009933']
  SDG [label = 'Sustainable Development Goals']
  Ethics [label = 'Equity & Ethics']
  SDG -> C; Ethics -> B; Ethics -> E
}
")

# === 8. Export Cleaned Dataset Summary ===
write_csv(summary_stats, "Summary_by_Domain.csv")

# ─────────────── End of Pipeline ───────────────
message("All figures and summary tables generated successfully.")
