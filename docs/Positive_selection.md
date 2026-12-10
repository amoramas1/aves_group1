Protein_Alignment.md 
### Genome Project - Part 5a
___________________________________________________________
Authors: Dhanya, Brooke, Anesu, Joshua, Andrès
___________________________________________________________
Date: 9 November 2026
___________________________________________________________

### Dhanya - Workflow ideation

>- Step 1: The common link between the longest_ids.fna and the orthologs protein files is the header (the short headers we made). The same short header is used for a gene's protein in the Orthofinder file and for its nucleotide sequence in longest_ids.fna. 

>- Step 2: We make a loop that goes through every single-copy orthogroup file (OG*. fa). For each one, we take the list of headers from the protein file (one per species) and use that list to pull out the matching nucleotide sequences from longest_ids.fna (all 15 species combined in one file??). We save these in a new nucleotide file for that orthogroup. 

>- Step 3: To add the gene name, we find the human header in the orthogroup ( from homSap_headers_index.txt) That line has the original NCBI header, and we take the gene name from [gene=...]. We save the nucleotide file as OGxxxx_GENE.fasta 

>- Step: 4: Now we have the relevant files to remove the stop codon (2b)


### Joshua - Workflow ideation

>- Step 1: Identify single-copy orthogroups and read each protein FASTA file from OrthoFinder.

>- Step 2: Extract protein sequence IDs and identify which species and sequence IDs belong to each.

>- Step 3: Find the CDS sequences which hold our nucelotide sequences but do this use the IDs in the protein sequence files.

>- Step 4: Using a loop we can compare the headers in both protein and longest sequence files. Retreive the matching sequences through identifying the headers. The retrieved sequences will then be combined into one nucleotide FASTA file per orthogroup.


### Andres - Workflow ideation
>- Step 1: Since the only thing on either file that stays constant are the headers, we find the files for longest_ids.fna and the orthofinder file for the species.

>- Step 2: We can create a loop where we have the entry for each gene to be printed onto a new file of both its nucleotide and amino acid form. 

>- Step 3: Repeat for everything

### <<<<<<< HEAD
>- What it actually does:
#Created our directory to store the protein alignments inside of orthogroup directory.
#Ran through all the single copy orthologue files generated previously in orthofinder_script. 
#Made a txt file with the Nt file names for homSap and species gene number. 
#Each of these homSap gene numbers were then assigned to their gene names.

### Brooke - Workflow
1. Identify the similarity between the protein and nucleotide sequences for each gene/orthogroup - i.e. headers
2. Take the headers and match to each orthogroup
3. Add the gene name by matching the headers
4. Create a file that contains both the nucleotide sequence and gene name for each orthogroup and species
5. Remove the stop codon. 


### Anesu - Workflow ideation
>- Step 1: first we can combine all 15 longest_ids.fna files into one CDS file, so every species sequences can be searched in one place.

>- Step 2: Then we loop over each single-copy orthogroup file from OrthoFinder and pull out the 15 protein IDs it contains.

>- Step 3: We use those IDs to retrieve the matching nucleotide sequences from the combined CDS file and save them as one nucleotide FASTA file per orthogroup. 

>- Step 4: To add the gene name, we can find the human ID  in each orthogroup and look it up in our txt file, where the gene name is inside. 