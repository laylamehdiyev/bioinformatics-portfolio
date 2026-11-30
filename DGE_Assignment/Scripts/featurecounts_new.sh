#!/bin/bash
#SBATCH -J counts_new
#SBATCH --cpus-per-task=8
#SBATCH --mem=32G
#SBATCH --time=02:00:00
#SBATCH -o counts_new_%j.out
#SBATCH -e counts_new_%j.err

set -e

# Activate the Subread software environment
source "$(conda info --base)/etc/profile.d/conda.sh"
conda activate /courses/BIOL2406.202710/shared/subread_env

# Count paired-end reads for the seven samples that passed QC
featureCounts \
    -a Homo_sapiens.GRCh38.115.gtf \
    -p --countReadPairs \
    -T 8 \
    -o counts_new.txt \
    bams/SRR1039508_Aligned.sortedByCoord.out.bam \
    bams/SRR1039509_Aligned.sortedByCoord.out.bam \
    bams/SRR1039512_Aligned.sortedByCoord.out.bam \
    bams/SRR1039517_Aligned.sortedByCoord.out.bam \
    aligned_new/SRR1039510_Aligned.sortedByCoord.out.bam \
    aligned_new/SRR1039514_Aligned.sortedByCoord.out.bam \
    aligned_new/SRR1039518_Aligned.sortedByCoord.out.bam
