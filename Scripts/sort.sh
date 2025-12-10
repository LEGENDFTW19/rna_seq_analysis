#!/bin/bash

#SBATCH --job-name=sorting_and_indexing_BAMfiles
#SBATCH --cpus-per-task=4
#SBATCH --time=04:00:00
#SBATCH --mem=25GB
#SBATCH --partition=pibu_el8
#SBATCH --output=/data/users/tsingh/rna_seq/RNA-seq/outputs/mapping_hisat2_%j.o
#SBATCH --error=/data/users/tsingh/rna_seq/RNA-seq/errors/mapping_hisat2_%j.e


INPUT_DIR="/data/users/tsingh/rna_seq/output_blood_mapping"
CONTAINER_SAM="/containers/apptainer/hisat2_samtools_408dfd02f175cd88.sif"
OUTPUT_DIR="/data/users/tsingh/rna_seq/output_blood_mapping"


# using for loop to iterate throught all the BAM files present in the input folder 
for bam in "$INPUT_DIR"/*.bam; do
    base=$(basename "$bam" .bam) # getting the name of file , which later to be used for the naming the output files
    sorted_bam="$OUTPUT_DIR/${base}_sorted.bam" # defining the output file name

    apptainer exec --bind /data/users/tsingh/rna_seq:/data/users/tsingh/rna_seq \
    "$CONTAINER_SAM" samtools sort -o "$sorted_bam" "$bam" # sorting BAM files by genomic coordinates using samtools

    apptainer exec --bind /data/users/tsingh/rna_seq:/data/users/tsingh/rna_seq \
    "$CONTAINER_SAM" samtools index "$sorted_bam" # indexing the BAM file using samtools 

done