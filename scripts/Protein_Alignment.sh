## Protein_Alignment.sh

## Author: Andres Oramas, Anesu Chapfika, Dhanya Keshava Kumar, Brooke Stewart, Joshua Thomas
## Date: 11/09/2026
## Description: 


#Directories
HOME="/data"
PROJECTDIR="$HOME/btec_640/genomics_project"
REPODIR="${PROJECTDIR}/aves_group1"
INPUTDIR="${PROJECTDIR}/input_data"
ANALYSISDIR="${REPODIR}/analysis"
OUTPUTDIR="${REPODIR}/output_data"
DOCDIR="${REPODIR}/docs"
SPECIESCODE="${DOCDIR}/species_code.txt"
ORTHODIR="$ANALYSISDIR/orthofinder/OrthoFinder/Results_Nov05"



#First we made two columns with information of Nt filename and homSap gene namw
#grep homSap $ORTHODIR/Single_Copy_Orthologue_Sequences/OG* | sed 's/:>/\t/g' | sed 's/.*OG/OG/g;s/.fa//g' | awk '{print $2"\t"$1}' > $DOCDIR/orthogroup_index.txt

# First we make a loop to look at homSap Headers and find the gene ID make two columns 
while read -r OG HEADER
do
    grep ${HEADER} $ANALYSISDIR/homSap_headers_index.txt | sed 's/].*//g;s/lcl.*.gene=//g' >> $DOCDIR/headers_genes.txt
done < ${DOCDIR}/orthogroup_index.txt

#Now we need to merge both orthogroup_index.txt and headers_genes.txt

join <(sort ${DOCDIR}/orthogroup_index.txt) <(sort ${DOCDIR}/headers_genes.txt) > ${DOCDIR}/final_orthofinder_table.txt



