

# Genomics Project- Part 4
Authors: Brooke, Anesu, Joshua, Andrès, Dhanya
___________________________________________________________
Date: 6 December 2026

## Orthofinder Outputs

What is the difference between Orthogroups.tsv and Orthogroups.GeneCount.tsv? Which one would you use to find the gene names of an orthogroup, and which one to find how many copies each species has?
>- Orthogroups.GeneCount.tsv shows the number of copies each species has of each orthogroup in a numerical table format while Orthogroups.tsv only shows the gene names of an orthogroup for each species as a list with the Orthogroup as the header.
>- 'less Orthogroups.GeneCount.tsv' 'less Orthogroups.tsv' 

Pick one orthogroup from Orthogroups_SingleCopyOrthologues.txt. How many sequences does its file in Single_Copy_Orthologue_Sequences/ have? Why that number?
>- OG0008610.fa : 14 sequences
>- This is the number of headers in this files followed by the sequences in this orthogroup
>- ' grep -c ">" OG0008610.fa '

Pick one large orthogroup (e.g. OG0000000). How many genes does it have?
>- OG0000000: 2352 genes
' grep -c ">" OG0000000.fa '

Open Orthologues/. How is it organized? What would you open to find the mouse ortholog of a human gene?
>- Orthologues/ is organized by species and then within each species directory there is a file comparing the protein sequence of titular species with that of all other species. To get a mouse ortholog of a human gene you would open " homSap_new_ids_protein__v__allMis_new_ids_protein.tsv" 
'pwd' and 'ls'

Look at the gene names inside any file. Can you tell which gene homSap_00123 is? What file do you need to translate it back to a gene name?
>- No it is hard to determine what specific gene homSap_00123 is from the file. In order to get this back to gene name it needs to be found in homSap_headers_index.txt.

## Comparative Genomics Questions
>- Disclaimer: This was when we only had the files for 14 species instead of all 15. 

Table: 

Category |allMis_new_ids_protein	| anaPla_new_ids_protein	|anoCar_new_ids_protein |	bosTau_new_ids_protein|	bufBuf_new_ids_protein|	chrPic_new_ids_protein|	danRer_new_ids_protein|	galGal_new_ids_protein|	homSap_new_ids_protein|	musMus_new_ids_protein|	oryLat_new_ids_protein|	ranTem_new_ids_protein|	taeGut_new_ids_protein|	xenTro_new_ids_protein|
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
|Number of genes	|20125	|17592	|20322	|21460	|21317	|24920	|28401	|17790	|20055	|22148	|23530	|23247	|16736	|21631|
|Number of genes in orthogroups|	19775|	17422|	19621|	20776|	20918|	24388|	26820|	17055|	19519|	21583|	22269|	22445|	16349|	21203|
|Number of unassigned genes|	350|	170|	701|	684|	399|	532|	1581|	735|	536|	565|	1261|	802|	387|	428|
|Percentage of genes in orthogroups|	98.3|	99.0|	96.6|	96.8|	98.1|	97.9|	94.4|	95.9|	97.3|	97.4|	94.6|	96.6|	97.7|	98.0|
|Number of genes in species-specific orthogroups|	244|	274|	715|	297|	255|	2011|	2058|	415|	254|	1542|	995|	980|	202|	841|
|Percentage of genes in species-specific orthogroups|	1.2|	1.6|	3.5|	1.4|	1.2|	8.1|	7.2|	2.3|	1.3|	7.0|	4.2|	4.2|	1.2|	3.9|

What % of all genes was assigned to orthogroups? Is any species far below the others? Why could that happen?
>- 96.9% 
>- The lowest percentage of genes assigned to orthogroups was 94.4% for danRer. This could be due to the possibility that this genome is not highly anotated yet.

How many orthogroups contain all species? How many are single-copy in all species?
>- 10141 orthogroups contain all species and 5669 for single-copy in all species. 

Teleost fishes had an extra whole-genome duplication. How do you think this affects the number of single-copy orthogroups across our 15 species?
>- This means that the total number of single-copy orthologues will decrease because any genes duplicated that were only found in teleost fishes will not show as singles. 

Compare the number of genes per species with the numbers from your Part III table (after keeping the longest CDS). Do they match? They must! If they don't, what went wrong?
>- Yes they match. 

