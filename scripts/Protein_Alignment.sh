## Protein_Alignment.sh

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
grep homSap $ORTHODIR/Single_Copy_Orthologue_Sequences/OG* | sed 's/:>/\t/g' | sed 's/.*OG/OG/g' > $DOCDIR/
orthogroup_index.txt

# First we make a loop to rename nucleotide filename 
while read -r OG HEADER
do
    grep ${HEADER} $ANALYSISDIR/homSap_headers_index.txt | sed 's/].*//g;s/lcl.*.gene=//g' >> $DOCDIR/headers_genes.txt
done < $DOCDIR/orthogroup_index.txt



#Created our directory to store the protein alignments inside of orthogroup directory.
#Ran through all the single copy orthologue files generated previously in orthofinder_script. 
#Made a txt file with the Nt file names for homSap and species gene number. 
#Each of these homSap gene numbers were then assigned to their gene names. 
