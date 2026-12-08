# Expectation Management Shifts the Representation of Unexpectedness

Code, data, and analyses for **Menashe, B., & Ben-Shachar, M. (2025)**, *Expectation management shifts the representation of unexpectedness*, presented at **ISCOL 2025** (The Israel Seminar on Computational Linguistics).

- **Paper:** [`paper/BMenashe_ISCOL2025.pdf`](paper/BMenashe_ISCOL2025.pdf)
- **Poster:** [`figures/poster.png`](figures/poster.png)

## Overview

We extract a linear **"expectedness" axis** from 384-D pretrained sentence-transformer embeddings (`all-MiniLM-L6-v2`) using Linear Discriminant Analysis (LDA) across **2,330** experimental and natural-discourse items, test its alignment with human neural responses (EEG N400), and quantify how expectation-management cues shift sentence representations.

### Experiment 1 — Experimental Sentences & EEG N400 Alignment
- **Dataset:** **1,330** experimentally constructed sentences paired with human EEG N400 recordings (Szewczyk & Federmeier, 2022).
- **Discriminability:** The LDA expectedness axis separates expected vs. unexpected sentences with **ROC-AUC = 0.83**.
- **Neural Alignment:** Projections of unexpected sentences along the latent axis significantly correlate with mean human **EEG N400** amplitudes (*r* = 0.11, *p* < 0.01).
- **Cue-Induced Vector Shifts:** Appending a mirative marker (*"surprisingly"*) significantly shifts unexpected sentences toward expectedness (*t* = 17.2, *p* < 0.0001), whereas a neutral cue (*"additionally"*) produces a small opposite shift (*t* = −6.5, *p* < 0.0001).

![Experiment 1 — N400 dataset LDA projections and cue shifts](figures/n400_plot_new.png)

### Experiment 2 — Natural-Discourse Sentence Pairs
- **Dataset:** **1,000** natural-text sentence pairs sampled from the *Discovery* discourse-marker corpus (connectors stripped prior to embedding).
- **Discriminability:** The LDA expectedness axis achieves **ROC-AUC = 0.93**.
- **Cue-Induced Vector Shifts:** Inserting a mirative marker (*"surprisingly"*) before the second sentence shifts representations toward expectedness (*t* = 17.0, *p* < 0.0001), replicating Experiment 1 on natural text, while a neutral cue (*"additionally"*) produces a small opposite shift (*t* = −2.8, *p* < 0.01).

![Experiment 2 — Natural sentence pairs LDA projections and cue shifts](figures/pairs_plot_new.png)

![ROC curves for LDA expectedness axis](figures/roc_curve.png)

## Repository Structure

| Directory | Contents |
| :--- | :--- |
| `notebooks/` | Python/Colab notebooks for embedding extraction (`all-MiniLM-L6-v2`), LDA probing, N400 alignment, and cue-shift analysis (`ISCOL_notebook.ipynb`, `df_n400_LDA.ipynb`, `df_pairs_LDA.ipynb`, CSV prep) |
| `scripts/` | R plotting and preprocessing scripts (`make_fig.R`, `make_fig_2.R`, `make_fig_3.R`, `make_fig_3a.R`, `preprocess_pairs.R`) |
| `Data/` | Processed stimulus tables, long/wide datasets, and saved LDA projections (`projections_df_n400.csv`, `projections_df_pairs.csv`) |
| `osfstorage-archive/` | Reference N400 summary dataset (`df_n400.csv`) |
| `figures/` | Publication figures, ROC curve, and ISCOL 2025 poster |
| `paper/` | ISCOL 2025 paper PDF (`BMenashe_ISCOL2025.pdf`) |

## Citation

> Menashe, B., & Ben-Shachar, M. (2025). Expectation management shifts the representation of unexpectedness. *Israel Seminar on Computational Linguistics (ISCOL 2025)*.
