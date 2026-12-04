# Phylogenetics Assignment
**Name:** Layla Mehdiyev  
**Course:** BIOL 2406 — Introduction to Bioinformatics  
**Semester:** Fall 2026

## About This Portfolio
The purpose of this assignment was to explore evolutionary relationships between species using protein sequence alignments and phylogenetic trees. This module consisted of two exercises: cytochrome c analysis and retroviral sequence analysis in fish.

## Repository Organization
- Cytochrome_c.Rmd — Completed cytochrome c exercise and answers
- Cytochrome_c.html — View completed cytochrome c analysis
- seqdump.txt — Original protein sequences with accession numbers
- seqdump_with_names.txt — Protein sequences with shortened species names
- cytochrome.phylip — PHYLIP sequence alignment
- cytochrome_alignment.png — Cytochrome c multiple sequence alignment
- cytochrome_tree.png — Cytochrome c phylogenetic tree
- cytochrome.phylip_phyml_tree.txt — PhyML tree output
- cytochrome.phylip_phyml_stats.txt — PhyML statistics
- cytochrome.phylip_phyml_boot_trees.txt — Bootstrap tree results
- cytochrome.phylip_phyml_boot_stats.txt — Bootstrap statistics
- RV_seqs_in_fish.Rmd — Completed retrovirus sequences in fish exercise
- RV_seqs_in_fish.html — View completed fish sequence analysis
- fish_align.fasta — Original fish protein sequence alignment
- fish_alignment.png — Fish multiple sequence alignment
- fish_tree.png — Final maximum likelihood tree with bootstrap support

## Submitted files and Locations
### Main Assignment Directory
- /home/mehdiyev.l/bioinformatics-portfolio/Phylogenetics_Assignment/

### README
- /home/mehdiyev.l/bioinformatics-portfolio/Phylogenetics_Assignment/README.md

### Cytochrome c Exercise
- /courses/BIOL2406.202710/students/mehdiyev.l/bioinformatics-portfolio/Phylogenetics_Assignment/Cytochrome_c.Rmd
- /courses/BIOL2406.202710/students/mehdiyev.l/bioinformatics-portfolio/Phylogenetics_Assignment/Cytochrome_c.html
- /courses/BIOL2406.202710/students/mehdiyev.l/bioinformatics-portfolio/Phylogenetics_Assignment/seqdump.txt
- /courses/BIOL2406.202710/students/mehdiyev.l/bioinformatics-portfolio/Phylogenetics_Assignment/seqdump_with_names.txt
- /courses/BIOL2406.202710/students/mehdiyev.l/bioinformatics-portfolio/Phylogenetics_Assignment/cytochrome.phylip
- /courses/BIOL2406.202710/students/mehdiyev.l/bioinformatics-portfolio/Phylogenetics_Assignment/cytochrome_alignment.png
- /courses/BIOL2406.202710/students/mehdiyev.l/bioinformatics-portfolio/Phylogenetics_Assignment/cytochrome_tree.png
- /courses/BIOL2406.202710/students/mehdiyev.l/bioinformatics-portfolio/Phylogenetics_Assignment/cytochrome.phylip_phyml_tree.txt
- /courses/BIOL2406.202710/students/mehdiyev.l/bioinformatics-portfolio/Phylogenetics_Assignment/cytochrome.phylip_phyml_stats.txt
- /courses/BIOL2406.202710/students/mehdiyev.l/bioinformatics-portfolio/Phylogenetics_Assignment/cytochrome.phylip_phyml_boot_trees.txt
- /courses/BIOL2406.202710/students/mehdiyev.l/bioinformatics-portfolio/Phylogenetics_Assignment/cytochrome.phylip_phyml_boot_stats.txt

### Retrovirus Sequences in Fish Exercise
- /courses/BIOL2406.202710/students/mehdiyev.l/bioinformatics-portfolio/Phylogenetics_Assignment/RV_seqs_in_fish.Rmd
- /courses/BIOL2406.202710/students/mehdiyev.l/bioinformatics-portfolio/Phylogenetics_Assignment/RV_seqs_in_fish.html
- /courses/BIOL2406.202710/students/mehdiyev.l/bioinformatics-portfolio/Phylogenetics_Assignment/fish_align.fasta
- /courses/BIOL2406.202710/students/mehdiyev.l/bioinformatics-portfolio/Phylogenetics_Assignment/fish_alignment.png
- /courses/BIOL2406.202710/students/mehdiyev.l/bioinformatics-portfolio/Phylogenetics_Assignment/fish_tree.png

## Cytochrome c Analysis
In this exercise, I compared 16 cytochrome c protein sequences from different species. I used BLASTp to find homologous sequences and Clustal Omega to align them, which resulted in an alignment of 110 positions. I then used PhyML with the LG model and 100 bootstrap replicates to create a phylogenetic tree.

Some of the results matched what I originally predicted. For example, horses and donkeys grouped together with a bootstrap value of 84%, which makes sense considering how closely related they are. I also noticed that many other branches had low bootstrap values. This could be because cytochrome c is a highly conserved protein, meaning there are not many differences between the sequences.

Overall, this exercise helped me understand how we can use protein sequences to study evolutionary relationships and why some of these relationships are better supported than others.

### Multiple Sequence Alignment

![Cytochrome c alignment](cytochrome_alignment.png)

### Phylogenetic Tree

![Cytochrome c phylogenetic tree](cytochrome_tree.png)

## Retrovirus Sequences in Fish Analysis
In this exercise, I worked with 20 retroviral protein sequences from different fish species with an alignment length of 418 positions. I used the Neighbor-Joining and Maximum Likelihood methods to compare the evolutionary relationships between these sequences.

After comparing the JTT, WAG, and LG models, I found that JTT had the lowest AIC value of 13005.51, making it the best fit for the data. Both trees showed similar groupings, although some of the branch lengths were different.

What I found most interesting was that all 19 counted nodes had bootstrap support of at least 70%. This was very different from the cytochrome c exercise, where many branches had low bootstrap values.

Overall, this exercise helped me better understand how protein sequences can reveal evolutionary relationships between retroviruses found in different fish species and how bootstrap values help us determine the strength of those relationships.

### Fish Sequence Alignment

![Fish sequence alignment](fish_alignment.png)

### Maximum Likelihood Tree

![Fish phylogenetic tree](fish_tree.png)

## Programs and Versions
- Explorer HPC
- R: Version 4.5.2
- RStudio: Version 2025.9.2.418
- R Markdown: Version 2.30
- NCBI BLASTp
- Clustal Omega
- PhyML: Version 3.3.20260528
- FigTree: Version 1.4.4
- ape: Version 5.8.1
- phangorn: Version 2.12.1
- seqinr: Version 4.2.44
- ggtree: Version 4.0.5
- ggplot2: Version 4.0.0

## Editing Notes
I shortened the original FASTA headers to common species names to make the cytochrome c alignment and phylogenetic tree easier to read. I also rooted the tree using yeast as the outgroup.

For the fish exercise, I adjusted the tree visualization so that all species names were visible and added a code chunk to save the sequence alignment as a PNG.

## Additional Notes
Both exercises were completed using Explorer HPC, RStudio, and online bioinformatics tools. All sequence files, completed scripts, HTML documents, alignments, and phylogenetic trees are included in the Phylogenetics_Assignment directory.
