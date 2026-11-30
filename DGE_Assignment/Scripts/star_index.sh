#!/bin/bash
#SBATCH -J indxJH
#SBATCH -N 2
#SBATCH -n 16
#SBATCH -o output_%j.txt
#SBATCH -e error_%j.txt
#SBATCH -t 24:00:00

# Activate the STAR conda environment
source "$(conda info --base)/etc/profile.d/conda.sh"
conda activate /courses/BIOL2406.202710/shared/star_env

# Build the STAR genome index
mkdir -p star_index

STAR --runMode genomeGenerate \
  --runThreadN 16 \
  --genomeDir star_index \
  --genomeFastaFiles Homo_sapiens.GRCh38.dna_sm.primary_assembly.fa \
  --sjdbGTFfile Homo_sapiens.GRCh38.115.gtf \
  --sjdbOverhang 99
