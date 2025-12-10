#!/bin/bash

#SBATCH --job-name=indexing_hisat2
#SBATCH --cpus-per-task=4
#SBATCH --time=10:00:00
#SBATCH --mem=16G
#SBATCH --partition=pibu_el8
#SBATCH --output=/data/users/tsingh/rna_seq/RNA-seq/outputs/indexing_hisat2_%j.o
#SBATCH --error=/data/users/tsingh/rna_seq/RNA-seq/errors/indexing_hisat2_%j.e



# setting the paths to the container and wher the files can be found respectigely how the index files should be named.
container="/containers/apptainer/hisat2_samtools_408dfd02f175cd88.sif"
reference_dir="/data/users/tsingh/rna_seq/Mouse_reference_genome"
genome_fasta="/data/users/tsingh/rna_seq/Mouse_reference_genome/Mus_musculus.GRCm39.dna.primary_assembly.fa"
gtf_file="/data/users/tsingh/rna_seq/Mouse_reference_genome/Mus_musculus.GRCm39.115.gtf"
index_prefix="$reference_dir/Mus_musculus_DNA_index"



apptainer exec --bind /data/users/tsingh/rna_seq:/data/users/tsingh/rna_seq $container \
    hisat2-build \
    -p ${SLURM_CPUS_PER_TASK} \
    "$genome_fasta" "$index_prefix"