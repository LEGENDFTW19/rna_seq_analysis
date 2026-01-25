# rna_seq_analysis
RNA Sequencing Project
RNA-seq Analysis of Toxoplasma gondii Infection in Mouse Blood
Overview

This repository contains the analysis workflow and results for a bulk RNA-sequencing project investigating transcriptional responses to Toxoplasma gondii infection in mouse blood samples. The study compares wild-type (WT) mice and interferon alpha/gamma receptor double knockout (DKO) mice in infected and control conditions.

The analysis follows a standard RNA-seq workflow, including quality control, read alignment, gene-level quantification, differential expression analysis, and functional enrichment. The project was carried out as part of a Bioinformatics course at the University of Bern.

Experimental Design

Organism: Mus musculus

Tissue: Blood

Genotypes:

Wild-type (WT)

Interferon α/γ receptor double knockout (DKO)

Conditions:

Uninfected control

Toxoplasma gondii infected

Replicates: 3–5 biological replicates per condition

The dataset is a subset of samples originally published by Singhania et al. (2019).

Repository Structure
rna_seq_analysis/
├── Scripts/                  # R scripts for downstream analysis
├── PCA_WT_blood.png          # PCA plot (WT blood samples)
├── heatmap.jpeg              # Heatmap of top variable genes
├── Volcano_*.png             # Volcano plots for DE comparisons
├── counts.text               # Gene-level count matrix
├── multiqc_report.html       # QC summary from MultiQC
└── README.md                 # Project overview

Analysis Workflow

Quality Control
Raw sequencing reads were assessed using FastQC and summarized with MultiQC.

Read Alignment
Reads were aligned to the Mus musculus reference genome using HISAT2.

Gene Quantification
Gene-level read counts were generated using featureCounts.

Differential Expression Analysis
Differential expression was performed in R using DESeq2, comparing:

WT infected vs WT control

DKO infected vs DKO control

WT infected vs DKO infected

Exploratory Data Analysis
Principal component analysis (PCA) and hierarchical clustering (heatmap) were used to assess sample relationships.

Functional Enrichment
Gene Ontology (Biological Process) enrichment was conducted using clusterProfiler.

Key Results

WT blood samples show strong transcriptional separation between infected and control conditions.

Infection induces widespread differential expression of immune-related genes in WT mice.

DKO mice display a reduced and altered transcriptional response to infection.

Direct comparison between infected WT and infected DKO samples reveals pronounced genotype-dependent differences.

GO enrichment highlights immune effector processes, leukocyte-mediated immunity, and inflammatory responses in WT blood samples.

Scripts

All downstream analyses were performed in R.
The Scripts/ directory contains commented R scripts for:

Loading and preprocessing count data

Differential expression analysis with DESeq2

PCA, heatmaps, and volcano plots

Gene Ontology enrichment analysis

References

Singhania, A. et al. (2019).
Transcriptional profiling unveils type I and II interferon networks in blood and tissues across diseases.
Nature Communications, 10, 2887.
