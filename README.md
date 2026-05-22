# EEG-RQA-Olfactory-Alzheimer

This repository contains the computational analysis pipeline developed as part of an academic research project investigating nonlinear EEG dynamics in Alzheimer's disease during olfactory stimulation.

The project explores how nonlinear and complexity-based EEG characteristics may reflect altered neural dynamics associated with cognitive decline in Alzheimer's disease (AD) and Mild Cognitive Impairment (MCI).

---

## Project Overview

Olfactory dysfunction is considered one of the earliest biomarkers of Alzheimer's disease. In this project, EEG recordings obtained during olfactory stimulation tasks were analyzed using nonlinear dynamical systems approaches, particularly phase space reconstruction and recurrence-based analysis.

The study focuses on investigating hidden dynamical structures in EEG signals through nonlinear state-space embedding and recurrence analysis techniques.

---

## Dataset

The dataset consists of preprocessed EEG recordings collected from older adult participants belonging to three groups:

- Healthy Controls (HC)
- Mild Cognitive Impairment (MCI)
- Alzheimer's Disease (AD)

EEG signals were recorded during olfactory perception experiments involving odor stimulation tasks.

The preprocessing steps prior to this repository were conducted as part of the broader research project. The current repository focuses on downstream computational and nonlinear EEG analysis.

---

## Analysis Workflow

### Step 1 — EEG Trial Cleaning and Validation

The first stage includes:
- noisy trial removal,
- label alignment,
- trial validation,
- metadata organization,
- and cleaned dataset generation.

Invalid or noisy trials are excluded prior to nonlinear analysis to improve data consistency and reliability.

File:
- `step1.m`

---

### Step 2 — Phase Space Reconstruction

EEG signals are transformed into reconstructed phase spaces using time-delay embedding techniques.

For each:
- subject,
- EEG channel,
- and trial,

the embedding lag (τ) and embedding dimension (m) are estimated automatically prior to nonlinear state-space reconstruction.

This stage prepares EEG signals for recurrence-based dynamical analysis.

File:
- `step2.m`

---

### Step 3 — Recurrence Plot Generation

Recurrence plots are generated from reconstructed EEG phase spaces using Euclidean-distance based recurrence computation.

The workflow includes:
- signal normalization,
- recurrence matrix generation,
- subject-wise and channel-wise recurrence analysis,
- and structured storage of recurrence representations.

File:
- `step3.m`

---

## Methods and Techniques

The project uses the following computational approaches:

- MATLAB
- EEG Signal Analysis
- Nonlinear Dynamical Systems
- Phase Space Reconstruction
- Time-Delay Embedding
- Recurrence Plot Analysis
- Complexity-Based EEG Analysis

---

## Notes

This repository represents the nonlinear EEG analysis pipeline developed during the research project and thesis work.

Some downstream statistical analyses, extended evaluations, and final interpretation stages were conducted separately within the broader project workflow.

---

## Research Motivation

The project aims to explore whether nonlinear EEG dynamics during olfactory stimulation can provide additional insight into neural alterations associated with Alzheimer's disease and cognitive decline.

By applying recurrence-based nonlinear analysis techniques, the study investigates hidden temporal structures and complexity patterns in EEG activity across participant groups.

---

## Repository Structure

- `step1.m` — EEG trial cleaning, noisy trial removal, and label alignment
- `step2.m` — Phase space reconstruction and nonlinear state-space embedding
- `step3.m` — Recurrence plot generation using recurrence-based nonlinear analysis

---

## Future Directions

Potential future extensions include:

- Recurrence Quantification Analysis (RQA)
- Entropy-based EEG analysis
- Statistical group comparison
- Machine learning classification
- Biomarker discovery for Alzheimer's disease
- Multimodal nonlinear analysis approaches

---

## Citation

If you use this repository or build upon this work, please cite appropriately.
