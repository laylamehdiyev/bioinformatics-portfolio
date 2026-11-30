# Bioinformatics Portfolio

**Name:** Layla Mehdiyev  
**Course:** BIOL 2406 — Introduction to Bioinformatics  
**Semester:** Fall 2026

## About This Portfolio
This folder contains my GEO and Differential Gene Expression (DGE) assignments. These assignments helped me practice accessing available sequencing data, working with RNA-seq data on Explorer, and performing differential gene expression analysis in RStudio. 

For this assignment, I used the GSE52778 dataset to investigate the effects of dexamethasone and albuterol on gene expression in human airway smooth muscle cells. 

## Repository Organization
- Scripts/ - Bash scripts and R Markdown code used throughout the analysis.
- Input/ - Accession lists and gene counts matrix.
- Output/ - FASTQ line counts, PCA plots, heatmaps, differential gene expression results, and HTML report.
- README.md - Description of the assignment, submitted files, and additional notes.

## Submitted Files and Locations
- /home/mehdiyev.l/bioinformatics-portfolio/DGE_Assignment/README.md - Describes the purpose, organization, submitted files, programs used, and editing notes for the GEO and Differential Gene Expression assignments.

### Scripts
- /home/mehdiyev.l/bioinformatics-portfolio/DGE_Assignment/Scripts/sra_download.sh - Downloads the untreated and dexamethasone samples.
- /home/mehdiyev.l/bioinformatics-portfolio/DGE_Assignment/Scripts/download_albuterol.sh - Downloads the albuterol samples.
- /home/mehdiyev.l/bioinformatics-portfolio/DGE_Assignment/Scripts/star_index.sh - Creates an index of the human reference genome.
- /home/mehdiyev.l/bioinformatics-portfolio/DGE_Assignment/Scripts/star_align.sh - Aligns the retained untreated and dexamethasone reads.
- /home/mehdiyev.l/bioinformatics-portfolio/DGE_Assignment/Scripts/star_align_new.sh - Aligns the retained albuterol reads.
- /home/mehdiyev.l/bioinformatics-portfolio/DGE_Assignment/Scripts/featurecounts_new.sh - Generates the counts matrix for the seven retained samples.
- /home/mehdiyev.l/bioinformatics-portfolio/DGE_Assignment/Scripts/GEO_airway_DGE.Rmd - My R code for the DGE analysis, PCA plots, and heatmaps.

### Input Files
- /home/mehdiyev.l/bioinformatics-portfolio/DGE_Assignment/Input/accessions.txt - List of the original sample accession numbers.
- /home/mehdiyev.l/bioinformatics-portfolio/DGE_Assignment/Input/albuterol_accessions.txt - List of the albuterol accession numbers.
- /home/mehdiyev.l/bioinformatics-portfolio/DGE_Assignment/Input/counts_new.txt - Counts matrix used for my DGE analysis.

### Output Files
- /home/mehdiyev.l/bioinformatics-portfolio/DGE_Assignment/Output/FASTQ_read_counts.txt - Line counts for each FASTQ file.
- /home/mehdiyev.l/bioinformatics-portfolio/DGE_Assignment/Output/GEO_airway_DGE.html - Knitted version of my completed R Markdown analysis.
- /home/mehdiyev.l/bioinformatics-portfolio/DGE_Assignment/Output/GEO_airway_PCA.png - PCA plot for the albuterol comparison.
- /home/mehdiyev.l/bioinformatics-portfolio/DGE_Assignment/Output/GEO_airway_heatmap.png - Top 50 gene heatmap for albuterol.
- /home/mehdiyev.l/bioinformatics-portfolio/DGE_Assignment/Output/GEO_albuterol_results.csv - DGE results for albuterol.
- /home/mehdiyev.l/bioinformatics-portfolio/DGE_Assignment/Output/GEO_dexamethasone_PCA.png - PCA plot for the dexamethasone comparison.
- /home/mehdiyev.l/bioinformatics-portfolio/DGE_Assignment/Output/GEO_dexamethasone_heatmap.png - Top 50 gene heatmap for dexamethasone.
- /home/mehdiyev.l/bioinformatics-portfolio/DGE_Assignment/Output/GEO_dexamethasone_results.csv - DGE results for dexamethasone.

### Additional Files
- /courses/BIOL2406.202710/students/mehdiyev.l/fastq_files/ - Original FASTQ files kept on Explorer due to their large file sizes.

## Programs and Versions
- Explorer HPC (Ubuntu 24.04.3 LTS)
- R: Version 4.5.2
- R Markdown: Version 2.30
- DESeq2: Version 1.50.2
- ggplot2: Version 4.0.0
- pheatmap: Version 1.0.13
- AnnotationDbi: Version 1.72.0
- org.Hs.eg.db: Version 3.22.0
- RStudio: Version 2025.9.2.418
- Bash: Version 5.2.21
- SRA Toolkit (modules 3.2.0 and 12Dec2024)
- FastQC
- MultiQC
- STAR
- featureCounts

## Editing Notes
- I added comments to my Bash scripts and R Markdown code to make each step easier to follow.
- I organized my scripts, input files, and output files into separate folders.
- I adjusted the heatmap dimensions to make the gene symbols easier to read.
- I saved my completed R Markdown analysis as an HTML file.

## Additional Notes
### GEO Assignment
- The dataset used for this assignment was GSE52778.
- The study investigated the effects of dexamethasone and albuterol on gene expression in human airway smooth muscle cells.
- The sequencing platform was Illumina HiSeq 2000.
- The sequencing reads were paired-end.
- The original dataset contained 16 samples, including four untreated samples and twelve treated samples.
- I selected twelve samples for this assignment, excluding the combined-treatment samples.

### FASTQ Quality Control
I used the wc -l command to check whether each pair of FASTQ files had the same number of reads. Since each read takes up four lines, I was able to check this by comparing the line counts.

As instructed in the assignment, I excluded any samples with mismatched read counts and continued the analysis with the remaining samples.
**Samples retained:**

- SRR1039508
- SRR1039509
- SRR1039510
- SRR1039512
- SRR1039514
- SRR1039517
- SRR1039518

**Samples excluded:**

- SRR1039513
- SRR1039516
- SRR1039520
- SRR1039521
- SRR1039522

Seven of the twelve selected samples passed the paired-end read-count check and were used for differential gene expression analysis.

The original FASTQ files were kept on Explorer due to their large file sizes:

/courses/BIOL2406.202710/students/mehdiyev.l/fastq_files/

### Differential Gene Expression Analysis
- I aligned the sequencing reads to the human reference genome using STAR.
- I used featureCounts to create a counts matrix for the seven remaining samples.
- I set up my DESeq2 object to account for differences in treatment and cell line.
- I removed genes with fewer than 10 total counts to filter out low-count genes.
- I created PCA plots to see how the samples grouped together based on their gene expression.
- I compared both treatment groups to the untreated samples using the same DESeq2 model.
- I used an adjusted p-value of 0.05 as my cutoff for statistical significance.
- I converted Ensembl IDs into gene symbols using AnnotationDbi and org.Hs.eg.db to make the results easier to interpret.
- I created heatmaps showing the top 50 ranked genes with available gene symbols for each treatment comparison.

### Limitations in Analysis
Five samples had unequal paired-end read counts, so I excluded them as instructed in the GEO assignment. Because of this, I was unable to include all four matched cell lines in each treatment comparison. I continued the analysis with the seven remaining samples while still accounting for differences between cell lines in DESeq2. However, the smaller sample size and missing matched pairs may affect the reliability of my results.

