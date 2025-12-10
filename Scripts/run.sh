#!/usr/bin/env bash

#SBATCH --cpus-per-task=1 \
#SBATCH --mem-per-cpu=10K \
#SBATCH --time=00:05:00 \
#SBATCH --partition=pibu_el8

OUTPUT_DIR="/data/users/tsingh/rna_seq/read_Bloods"
INPUT_DIR="/data/users/tsingh/rna_seq/read_Bloods"
SCRIPT_DIR="/data/users/tsingh/run_fastqc.sh"

touch /data/users/tsingh/yes.sh
echo "starting loop..." > /data/users/tsingh/yes.sh
mkdir $OUTPUT_DIR

for file in $INPUT_DIR/*.gz; do
    sbatch $SCRIPT_DIR $file
    echo "$file is running qc" >> /data/users/tsingh/yes.sh
done