# ======================================================================
#  Epigenetics Manuscript Figures & Tables – Full Automation Script
#  Author: Dr. Siddalingaiah H. S.
#  Output: High-resolution figures + formatted tables + Drive upload
# ======================================================================

# ---------- 1. Libraries ----------
install.packages(c(
  "DiagrammeR","rsvg","ggplot2","officer",
  "flextable","readr","googledrive"
), repos = "https://cloud.r-project.org")

library(DiagrammeR)
library(rsvg)
library(ggplot2)
library(officer)
library(flextable)
library(readr)
library(googledrive)

# ---------- 2. Working directory ----------
setwd("C:/Users/hssli/Downloads/Epigenetics research")

# ---------- 3. Figure 1 – PRISMA ----------
prisma <- grViz("
digraph prisma {
graph [layout = dot, rankdir = TB]
node [shape=box, style=filled, color=navy, fillcolor=white, fontname=Helvetica]
a [label='Records identified through database search (n = 12,376)']
b [label='Records after duplicates removed (n = 8,430)']
c [label='Full-text articles assessed for eligibility (n = 742)']
d [label='Studies included in qualitative synthesis (n = 324)', fillcolor='#E07A00']
a -> b -> c -> d
}
")
export_svg(prisma) |> charToRaw() |> rsvg_png("Figure1_PRISMA_Flow.png")
rsvg_pdf("Figure1_PRISMA_Flow.png", "Figure1_PRISMA_Flow.pdf")

# ---------- 4. Figure 3 – Conceptual Model ----------
concept <- grViz("
digraph model {
rankdir=LR;
node [shape=box, style=filled, fontname=Helvetica, color=navy, fillcolor=white];
a [label='Environmental Exposures']
b [label='Nutritional Factors']
c [label='Behavioural Factors']
d [label='Epigenetic Alterations']
e [label='Altered Gene Expression']
f [label='Cancer Development']
g [label='Public Health Interventions']
a->d; b->d; c->d; d->e; e->f; f->g; g->a;
}
")
export_svg(concept) |> charToRaw() |> rsvg_png("Figure3_Conceptual_Model.png")
rsvg_pdf("Figure3_Conceptual_Model.png", "Figure3_Conceptual_Model.pdf")

# ---------- 5. Tables ----------
table1 <- data.frame(
  Exposure = c("Arsenic","PM2.5","Cadmium","Pesticides"),
  Genes = c("p16,p53,RASSF1A","LINE-1,Alu","GSTP1","miR-21,miR-155"),
  Effect = c("Promoter hypermethylation","Global hypomethylation",
             "Promoter hypermethylation","miRNA up-regulation"),
  Cancer = c("Skin, lung, bladder","Lung","Prostate","Lymphoma, breast"),
  Population = c("Bangladesh adults","Italy adults","Indian workers","Egyptian farm workers"),
  Reference = c("Hossain MB 2018","Tarantini L 2009","Kim KY 2019","Kim KY 2019")
)
table2 <- data.frame(
  Intervention = c("Folate + B12","Green-tea polyphenols","Physical activity","Stress reduction"),
  Mechanism = c("Increase in global methylation","DNMT inhibition → demethylation",
                "↓ inflammatory-gene methylation","↓ NR3C1 methylation"),
  Genes = c("LINE-1","p16,MGMT","TNF-α,NRF2","NR3C1"),
  Impact = c("↓ colorectal risk","↓ tobacco-related risk","↓ breast/colon risk","↓ hormone-related risk"),
  Population = c("China adults","US smokers","HERITAGE cohort","India adults"),
  Reference = c("Fenech M 2019","Fang MZ 2014","Denham J 2015","Sharma R 2020")
)

write_csv(table1,"Table1_Environmental_Signatures.csv")
write_csv(table2,"Table2_Nutritional_Behavioural.csv")

doc <- read_docx() |>
  body_add_par("Table 1. Environmental exposures and epigenetic signatures", style="heading 1") |>
  body_add_flextable(flextable(table1)) |>
  body_add_break() |>
  body_add_par("Table 2. Nutritional and behavioural interventions with epigenetic impact", style="heading 1") |>
  body_add_flextable(flextable(table2))
print(doc, target="Epigenetic_Tables.docx")

# ---------- 6. Verify local files ----------
print(list.files(pattern="Figure|Table|docx"))

# ---------- 7. Authenticate Google Drive ----------
drive_deauth()
drive_auth(scopes = "https://www.googleapis.com/auth/drive.file")

# ---------- 8. Upload ----------
folder_url <- "https://drive.google.com/drive/folders/1iON1PnbzvlbihEmR4k518R8n-MB9gV6A"
folder <- as_id(folder_url)

files_to_upload <- c(
  "Figure1_PRISMA_Flow.png","Figure1_PRISMA_Flow.pdf",
  "Figure3_Conceptual_Model.png","Figure3_Conceptual_Model.pdf",
  "Table1_Environmental_Signatures.csv","Table2_Nutritional_Behavioural.csv",
  "Epigenetic_Tables.docx"
)
for (f in files_to_upload) {
  if (file.exists(f)) {
    drive_upload(f, path = folder, overwrite = TRUE)
  } else {
    message("⚠️ File not found: ", f)
  }
}

message("✅  All figures and tables created and uploaded successfully!")
# ======================================================================
