Protein_Alignment.sh

## Author: Andres Oramas, Anesu Chapfika, Dhanya Keshava Kumar, Brooke Stewart, Joshua Thomas
## Date: 11/09/2026
## Description: 


#Directories

PROJECTDIR="$HOME/btec_640/genomics_project"
REPODIR="${PROJECTDIR}/aves_group1"
INPUTDIR="${PROJECTDIR}/input_data"
ANALYSISDIR="${REPODIR}/analysis"
OUTPUTDIR="${REPODIR}/output_data"
DOCDIR="${REPODIR}/docs"
SPECIESCODE="${DOCDIR}/species_code.txt"
ORTHODIR="$ANALYSISDIR/orthofinder/OrthoFinder/Results_Nov05"


#First we made two columns with information of Nt filename and Species gene number
grep homSap OG* | sed 's/:>/\t/g' > $DOCDIR/orthogroup_index.txt

# First we make a loop to rename nucleotide filename 
While read - r OG HEADER
do
    grep $HEADER homSap_headers_index.txt | sed 's/].*//g';s/lcl.*.gene=/\t${OG}/g' > headers_genes.txt
done < orthogroup_index.txt

# Assign file names for output
# Find orthogroup header, gene and sp (humans)
# generate 1 file with two columns 
# 1st column orthogroup
# 2nd column gene
