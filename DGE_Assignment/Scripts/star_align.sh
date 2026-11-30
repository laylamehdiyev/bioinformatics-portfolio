#!/bin/bash
#SBATCH -J alignJH
#SBATCH -N 1
#SBATCH -n 1
#SBATCH -o output_%j.txt
#SBATCH -e error_%j.txt
#SBATCH --cpus-per-task=16
#SBATCH --mem=80G
#SBATCH --time=12:00:00

# Activate the STAR conda environment
source "$(conda info --base)/etc/profile.d/conda.sh"
conda activate /courses/BIOL2406.202710/shared/star_env

# Directory containing the genome index
GENOME_DIR="star_index"

# Directory containing the FASTQ files
FASTQ_DIR="fastq_files"

# Create output directory if it doesn't exist
mkdir -p aligned_output

# Loop through untreated and dexamethasone samples that passed QC
for SAMPLE in SRR1039508 SRR1039509 SRR1039512 SRR1039517; do
    READ1="${FASTQ_DIR}/${SAMPLE}_1.fastq"

    # Define input files
    READ2="${FASTQ_DIR}/${SAMPLE}_2.fastq"

    # Align paired-end reads to the human reference genome
    STAR --runThreadN 16 \
         --genomeDir "${GENOME_DIR}" \
         --readFilesIn "$READ1" "$READ2" \
         --outFileNamePrefix "aligned_output/${SAMPLE}_" \
         --outSAMtype BAM SortedByCoordinate

done
