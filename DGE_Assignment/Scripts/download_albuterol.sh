#!/bin/bash
#SBATCH --time=12:00:00
#SBATCH --cpus-per-task=4
#SBATCH --mem=16G

set -e

module load sratoolkit/12Dec2024

# Download and extract paired-end FASTQ files
mkdir -p fastq_files

while read -r accession
do
    prefetch "$accession"
    fasterq-dump --split-files -e 4 \
        -O fastq_files "$accession"
done < albuterol_accessions.txt
