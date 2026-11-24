#!/bin/bash
## Protein_Alignment.sh

## Author: Andres Oramas, Anesu Chapfika, Dhanya Keshava Kumar, Brooke Stewart, Joshua Thomas
## Date: 11/09/2026
## Description: 


#Dedining Directories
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
grep homSap ${ORTHODIR}/Single_Copy_Orthologue_Sequences/OG* | sed 's/:>/\t/g' | sed 's/.*OG/OG/g;s/.fa//g' | awk '{print $2"\t"$1}' > ${DOCDIR}/orthogroup_index.txt

# First we make a loop to look at homSap Headers and find the gene ID make two columns 
while read -r OG HEADER
do
    grep ${HEADER} $ANALYSISDIR/homSap_headers_index.txt | sed 's/].*//g;s/lcl.*.gene=//g' >> ${DOCDIR}/headers_genes.txt
done < ${DOCDIR}/orthogroup_index.txt

#Now we need to merge both orthogroup_index.txt and headers_genes.txt

join <(sort ${DOCDIR}/orthogroup_index.txt) <(sort ${DOCDIR}/headers_genes.txt) > ${DOCDIR}/final_table.txt


#Get headers from proteins Orthogroup:
mkdir /data/btec_640/genomics_project/aves_group1/analysis/sequence_analysis

#Combine all the longest_ids.fna files into one all spp longest ids
cat ${ANALYSISDIR}/*longest_ids.fna > ${ANALYSISDIR}/all_species_longest_ids.fna


#Match the protein files to nucleotide files from the final table made

while read SPC OG GENE
do
seqkit seq -n -i ${ORTHODIR}/Single_Copy_Orthologue_Sequences/${OG}.fa > $DOCDIR/${OG}_header.txt
seqkit grep -f ${DOCDIR}/${OG}_header.txt ${ANALYSISDIR}/all_species_longest_ids.fna > $ANALYSISDIR/sequence_analysis/${OG}_${GENE}.fna
done < $DOCDIR/final_table.txt


mkdir -p ${ANALYSISDIR}/sequence_analysis/No_Stop

# Remove the * (stop codon) at the end of the PROTEIN sequence file

seqkit replace -s -p '\*$' -r '' ${ANALYSISDIR}/orthofinder/*_new_ids_protein.faa > ${ANALYSISDIR}/sequence_analysis/No_Stop/*_protein_NoStop.faa

# CDS: remove the last 3 nucleotides if they correspond to a stop codon at the end  of each sequence

seqkit replace -s -p '(?i)(TAA|TAG|TGA)$' -r '' $ANALYSISDIR/sequence_analysis/${OG}_${GENE}.fna > ${ANALYSISDIR}/sequence_analysis/No_Stop/${OG}_${GENE}_Nt_NoStop.fna