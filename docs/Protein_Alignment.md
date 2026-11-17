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

### Joshua - Workflow ideation

Step 1: Identify single-copy orthogroups and read each protein FASTA file from OrthoFinder.

Step 2: Extract protein sequence IDs and identify which species and sequence IDs belong to each.

Step 3: Find the CDS sequences which hold our nucelotide sequences but do this use the IDs in the protein sequence files.

Step 4: Using a loop we can compare the headers in both protein and longest sequence files. Retreive the matching sequences through identifying the headers. The retrieved sequences will then be combined into one nucleotide FASTA file per orthogroup.


### Andres - Workflow ideation
Step 1: Since the only thing on either file that stays constant are the headers, we find the files for longest_ids.fna and the orthofinder file for the species.

Step 2: We can create a loop where we have the entry for each gene to be printed onto a new file of both its nucleotide and amino acid form. 

Step 3: Repeat for everything

<<<<<<< HEAD
What it actually does:
#Created our directory to store the protein alignments inside of orthogroup directory.
#Ran through all the single copy orthologue files generated previously in orthofinder_script. 
#Made a txt file with the Nt file names for homSap and species gene number. 
#Each of these homSap gene numbers were then assigned to their gene names.
=======
### Brooke - Workflow
1. Identify the similarity between the protein and nucleotide sequences for each gene/orthogroup - i.e. headers
2. Take the headers and match to each orthogroup
3. Add the gene name by matching the headers
4. Create a file that contains both the nucleotide sequence and gene name for each orthogroup and species
5. Remove the stop codon. 
<<<<<<< HEAD

=======
>>>>>>> c4c0ebbebd32690196ca29a708b465a99fd408a2
>>>>>>> 0332544cf563519719e42677b173ed03c34b840e
