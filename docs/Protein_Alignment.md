Protein_Alignment.md 
### Genome Project - Part 5a
___________________________________________________________
Authors: Dhanya, Brooke, Anesu, Joshua, Andrès
___________________________________________________________
Date: 9 November 2026
___________________________________________________________

### Dhanya - Workflow ideation

Step 1: The common link between the longest_ids.fna and orthologs file is the header (it is the short headers that we made into a species.txt file)

Step 2: So we make a loop that finds headers in both the files and compare them, finally print and save it in a file. So we have both protein sequence from orthofinder and nucleotide sequence from longest_ids.fna in a single output with their common header.


