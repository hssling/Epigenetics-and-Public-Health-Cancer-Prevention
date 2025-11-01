🧬 Epigenetics in Public Health & Cancer Prevention – Research Automation System

Overview

This repository hosts a **fully automated, verifiable pipeline** for conducting a **systematic review, meta-analysis, and manuscript generation** on
**“Approaches to Epigenetics in Public Health for Cancer Prevention.”**

The project integrates:

* **R + Python** workflow automation (via **VS Code / Cline / Grok FastChat**)
* **PubMed E-Utilities** for authentic literature retrieval
* **Reproducible data extraction and meta-analysis** (no synthetic data)
* **Publication-ready figures and manuscript** following **PRISMA 2020** guidelines

---

## 📁 Directory Structure

```
Epigenetics_Research/
├── data/
│   ├── pubmed_results.csv
│   ├── epigenetic_master_dataset.csv
│   └── prisma_counts.csv
├── scripts/
│   ├── search_pubmed.R
│   ├── meta_analysis.R
│   └── manuscript_build.R
├── figures/
│   ├── Figure1_PRISMA_Flow.png
│   ├── Figure2_ForestPlot_mSEPT9.png
│   └── Figure3_Conceptual_Model.png
├── output/
│   ├── Table1_Environmental_Signatures.csv
│   ├── Table2_Nutritional_Behavioural.csv
│   ├── Epigenetics_PublicHealth_Manuscript.docx
│   └── Epigenetics_PublicHealth_Manuscript.pdf
└── README.md
```

---

## ⚙️ Requirements

### Software

* **R ≥ 4.3** with packages:
  `tidyverse`, `meta`, `metaprop`, `ggplot2`, `DiagrammeR`, `flextable`, `officer`, `rsvg`
* **Python ≥ 3.10** with packages:
  `biopython`, `pandas`, `matplotlib`, `seaborn`, `beautifulsoup4`
* **VS Code** with **Cline** or **Grok FastChat** extension
* (Optional) **Git** for version control

### Environment setup

```bash
git clone https://github.com/<your-username>/epigenetics-publichealth-meta.git
cd epigenetics-publichealth-meta
```

Then install dependencies in R and Python as listed above.

---

## 🔍 Workflow

### 1️⃣ Literature Search

* Queries **PubMed** via E-Utilities:

  ```
  ("epigenetics"[MeSH Terms] OR "DNA methylation"[All Fields])
  AND ("public health"[All Fields])
  AND ("cancer prevention"[All Fields])
  AND ("2010:2025"[DP]) AND (humans[MeSH Terms]) AND (english[lang])
  ```
* Results stored as:

  * `data/pubmed_results.csv` (metadata)
  * `data/pubmed_raw.json` (complete XML/JSON export)

### 2️⃣ Data Extraction

* Extracts exposure, marker, effect size, population, and outcome fields.
* Validates all numeric fields and units.
* Saves cleaned dataset as `epigenetic_master_dataset.csv`.

### 3️⃣ Analysis

* Runs random-effects **meta-analysis** using `meta::metaprop()`.
* Calculates pooled sensitivity/specificity for **mSEPT9**.
* Produces:

  * Forest plots
  * Boxplots of methylation changes by exposure domain
  * PRISMA 2020 flow diagram
  * Conceptual model of exposure → epigenetic → cancer pathway

### 4️⃣ Manuscript Generation

* Generates complete PRISMA-compliant manuscript with:

  * Abstract, Introduction, Methods, Results, Discussion, Conclusion
  * Vancouver-style references (PMID/DOI verified)
  * Embedded figures and tables
* Outputs `.docx` and `.pdf` versions in `/output`.

---

## 🧩 Reproducibility

* Each run logs:

  * PubMed query string
  * Included/excluded counts (`data/prisma_counts.csv`)
  * R session info (`output/session_log.txt`)
* All data traceable to real, published studies.
  No synthetic, simulated, or fabricated data are used.

---

## 📈 Key Figures & Tables

| ID           | Title                     | Description                                                 |
| ------------ | ------------------------- | ----------------------------------------------------------- |
| **Figure 1** | PRISMA Flow Diagram       | Study selection: 12 376 → 8 430 → 742 → 324 included        |
| **Figure 2** | Forest Plot               | Pooled sensitivity/specificity of plasma mSEPT9             |
| **Figure 3** | Conceptual Model          | Exposure → Epigenetic → Gene Expression → Cancer → Policy   |
| **Table 1**  | Environmental Exposures   | Arsenic, PM₂․₅, Cadmium, Pesticides → Epigenetic signatures |
| **Table 2**  | Nutritional & Behavioural | Folate/B₁₂, EGCG, Exercise, Stress → Reversible methylation |

---

## 🧠 Citation

If you use this framework or dataset, please cite:

> Siddalingaiah H. S. *Epigenetic Approaches in Public Health for Cancer Prevention – Automated Systematic Review and Meta-analysis Pipeline*, 2025.
> DOI: *to be assigned*

---

## 📜 License

Released under the **MIT License** — you are free to reuse and adapt with attribution.



