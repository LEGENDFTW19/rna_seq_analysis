#!/bin/bash

#SBATCH --job-name=mapping_hisat2
#SBATCH --cpus-per-task=4
#SBATCH --time=04:00:00
#SBATCH --mem=8G
#SBATCH --partition=pibu_el8
#SBATCH --output=/data/users/tsingh/rna_seq/RNA-seq/outputs/mapping_hisat2_%j.o
#SBATCH --error=/data/users/tsingh/rna_seq/RNA-seq/errors/mapping_hisat2_%j.e



# Defining paths as variables 
# path to container
container="/containers/apptainer/hisat2_samtools_408dfd02f175cd88.sif"
reference_dir="/data/users/tsingh/rna_seq/Mouse_reference_genome"
# below is location to where my index file for the mus musculus is stored 
hisat2_index="$reference_dir/Mus_musculus_DNA_index"
# reads_dir is the path where my fastq files are stored and output_dir is the path to where i want to store the output  results 
reads_dir="/data/users/tsingh/rna_seq/read_Bloods_real"   
output_dir="/data/users/tsingh/rna_seq/output_blood_mapping"


# Loop over all forward reads (ending with _1.fastq.gz)
for R1 in "$reads_dir"/*_1.fastq.gz
do
    # Extract sample name
    sample=$(basename "$R1" _1.fastq.gz)
    
    # Define reverse read and output SAM file and for output .sam extension i have taken bcz it creates the SAM files 
    R2="$reads_dir/${sample}_2.fastq.gz"
    OUT="$output_dir/${sample}.sam"

    # Run HISAT2 inside the container
    apptainer exec --bind /data/users/tsingh/rna_seq:/data/users/tsingh/rna_seq "$container" \
        hisat2 -p $SLURM_CPUS_PER_TASK \
        --rna-strandness RF \
        -x "$hisat2_index" \
        -1 "$R1" -2 "$R2" \
        -S "$OUT"
done


container_sam="/containers/apptainer/hisat2_samtools_408dfd02f175cd88.sif"

# conversion of SAM file to BAM files 
for SAM_FILE in "$output_dir"/*.sam
do
    sample=$(basename "$SAM_FILE" .sam) # getting the sample name 
    BAM_FILE="$output_dir/${sample}.bam" # giving the path where BAM files needs to be stored 
    
    # Convert SAM to BAM using samtools inside the container
    apptainer exec --bind /data/users/tsingh/rna_seq:/data/users/tsingh/rna_seq "$container_sam" \
        samtools view -bS "$SAM_FILE" > "$BAM_FILE"

done