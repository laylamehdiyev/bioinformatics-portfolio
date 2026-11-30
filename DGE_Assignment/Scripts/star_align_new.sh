#!/bin/bash
#SBATCH -J align_new
#SBATCH -N 1
#SBATCH -n 1
#SBATCH -o align_new_%j.out
#SBATCH -e align_new_%j.err
#SBATCH --cpus-per-task=16
#SBATCH --mem=80G
#SBATCH --time=12:00:00

set -e

# Activate the STAR software environment
source "$(conda info --base)/etc/profile.d/conda.sh"
conda activate /courses/BIOL2406.202710/shared/star_env

GENOME_DIR="star_index"
FASTQ_DIR="fastq_files"

mkdir -p aligned_new

# Loop through albuterol samples that passed QC
for SAMPLE in SRR1039510 SRR1039514 SRR1039518
do
    READ1="${FASTQ_DIR}/${SAMPLE}_1.fastq"
    READ2="${FASTQ_DIR}/${SAMPLE}_2.fastq"

    # Align paired-end reads and generate sorted BAM files
    STAR --runThreadN 16 \
        --genomeDir "$GENOME_DIR" \
        --readFilesIn "$READ1" "$READ2" \
        --outFileNamePrefix "aligned_new/${SAMPLE}_" \
        --outSAMtype BAM SortedByCoordinate
done
