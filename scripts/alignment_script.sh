### Alignment and Selection analysis
### Author: Diana Moreno, Andres Oramas, Anesu Chapfika, Dhanya Keshava Kumar, Brooke Stewart, Joshua Thomas
## Version 1.1
###
## Instructions:
## Modify this script with the corresponding variables


### Variables
HOME="/data"
PROJECTDIR="${HOME}/btec_640/genomics_project"
REPODIR="${PROJECTDIR}/aves_group1"
INPUTDIR="${PROJECTDIR}/input_data"
ANALYSISDIR="${REPODIR}/analysis"
OUTPUTDIR="${REPODIR}/output_data"
DOCDIR="${REPODIR}/docs"
SPECIESCODE="${DOCDIR}/species_code.txt"
ORTHODIR="${ANALYSISDIR}/orthofinder/OrthoFinder/Results_Nov05/Single_Copy_Orthologue_Sequences"
# Define the directory for PAL2NAL, which is used for codon alignment
PAL2NAL="${HOME}/btec_640/PAL2NAL"
# Define the directory for the selection analysis
SELECTION_DIR="${ANALYSISDIR}/selection_analysis"
# Define the directory for the selection analysis output in nucleotides
CDS_DIR=${SELECTION_DIR}/nucleotides


## Create a log file with all the Orthogroups names to assign a PREFIX

ls ${ORTHODIR} | sed 's/\.fa$//' > ${SELECTION_DIR}/OG_prefix.txt

# Remove stop codons and make alignments

while read -r PREFIX
do
    # 1. Remove the stop codon at the end of the PROTEIN sequences
   seqkit replace -s -p '\*$' -r '' ${ORTHODIR}/${PREFIX}.fa > ${SELECTION_DIR}/proteins/${PREFIX}_protein_final.faa

    # 2. Remove the stop codon at the end of the CDS sequences
   seqkit replace -s -p '(?i)(TAA|TAG|TGA)$' -r '' ${ANALYSISDIR}/selection_analysis/${PREFIX}.fna > ${SELECTION_DIR}/nucleotides/${PREFIX}_cds_final.fasta

    # 3. Protein alignment
    mafft --auto --quiet ${SELECTION_DIR}/proteins/${PREFIX}_protein_final.faa > ${SELECTION_DIR}/proteins/${PREFIX}_protein.aln

    # 4. Codon alignment
    ${PAL2NAL} ${SELECTION_DIR}/proteins/${PREFIX}_protein.aln ${SELECTION_DIR}/nucleotides/${PREFIX}_cds_final.fasta -output fasta > ${SELECTION_DIR}/nucleotides/${PREFIX}_codon_aln.fasta

    # 5. Remove the numbers from the headers: homSap_125 -> homSap
    seqkit replace -p '_[0-9]+$' -r '' ${SELECTION_DIR}/nucleotides/${PREFIX}_codon_aln.fasta > ${SELECTION_DIR}/${PREFIX}_final_aln.fasta

done < ${SELECTION_DIR}/OG_prefix.txt