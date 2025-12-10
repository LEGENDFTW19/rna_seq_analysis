#!/bin/bash

#SBATCH --job-name=counts
#SBATCH --cpus-per-task=6
#SBATCH --time=04:00:00
#SBATCH --mem=20GB
#SBATCH --partition=pibu_el8
#SBATCH --output=/data/users/tsingh/rna_seq/featurecounts_%j.o
#SBATCH --error=/data/users/tsingh/rna_seq/featurecounts_%j.e

# Use the newest available Subread container
CONTAINER_SUBREAD="/containers/apptainer/subread_2.0.6.sif"

# Directories
BAM_DIR="/data/users/tsingh/rna_seq/output_blood_mapping"
GTF="/data/users/tsingh/rna_seq/Mouse_reference_genome/Mus_musculus.GRCm39.115.gtf"
OUT="/data/users/tsingh/rna_seq/count"

# Select only the sorted BAM files
BAMS=$(ls $BAM_DIR/*_sorted.bam)

# Run featureCounts inside the container
apptainer exec --bind /data/users/tsingh/rna_seq:/data/users/tsingh/rna_seq \
    "$CONTAINER_SUBREAD" \
    featureCounts \
        -T $SLURM_CPUS_PER_TASK \
        -s 2 \
        -p \
        -t exon \
        -g gene_id \
        -a "$GTF" \
        -o "$OUT" \
        $BAMS
