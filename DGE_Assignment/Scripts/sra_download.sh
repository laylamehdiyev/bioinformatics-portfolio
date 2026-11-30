#!/bin/bash
#SBATCH --time=12:00:00

# Load the SRA Toolkit
module load sratoolkit/3.2.0

# Download SRA sequencing data
prefetch SRR1039508 SRR1039512 SRR1039516 SRR1039520

# Extract paired-end FASTQ files
fasterq-dump --split-files SRR1039508 SRR1039512 SRR1039516 SRR1039520 SRR1039509 SRR1039513 SRR1039517 SRR1039521

