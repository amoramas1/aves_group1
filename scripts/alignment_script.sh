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
PAL2NAL="${HOME}/btec_640/PAL2NAL"
# /data/btec_640/genomics_project/aves_group1/analysis/all_species_longest_ids.fna
CDS_DIR=
SELECTION_DIR="${ANALYSISDIR}/selection_analysis"

# Make directory for No Stop sequence
mkdir -p ${ANALYSISDIR}/sequence_analysis/No_Stop

# Remove the * (stop codon) at the end of the PROTEIN sequence file

seqkit replace -s -p '\*$' -r '' ${ANALYSISDIR}/orthofinder/*_new_ids_protein.faa > ${ANALYSISDIR}/sequence_analysis/No_Stop/*_protein_NoStop.faa

# CDS: remove the last 3 nucleotides if they correspond to a stop codon at the end  of each sequence

seqkit replace -s -p '(?i)(TAA|TAG|TGA)$' -r '' $ANALYSISDIR/sequence_analysis/${OG}_${GENE}.fna > ${ANALYSISDIR}/sequence_analysis/No_Stop/${OG}_${GENE}_Nt_NoStop.fna

## Create a log file with all the Orthogroups names to assign a PREFIX

ls ${ORTHODIR} | sed 's/\.fa$//' > ${SELECTION_DIR}/OG_prefix.txt

# Remove stop codons and make alignments

while read -r PREFIX
do
    # 1. Remove the stop codon at the end of the PROTEIN sequences
    seqkit replace -s -p '\*$' -r '' ${ORTHODIR}/${PREFIX}.fa > ${SELECTION_DIR}/${PREFIX}_protein_final.faa

    # 2. Remove the stop codon at the end of the CDS sequences
    seqkit replace -s -p '(?i)(TAA|TAG|TGA)$' -r '' ${CDS_DIR}/${PREFIX}_*.fasta > ${SELECTION_DIR}/${PREFIX}_cds_final.fasta

    # 3. Protein alignment
    mafft --auto --quiet ${SELECTION_DIR}/${PREFIX}_protein_final.faa > ${SELECTION_DIR}/${PREFIX}_protein.aln

    # 4. Codon alignment
    ${PAL2NAL} ${SELECTION_DIR}/${PREFIX}_protein.aln ${SELECTION_DIR}/${PREFIX}_cds_final.fasta -output fasta > ${SELECTION_DIR}/${PREFIX}_codon_aln.fasta

    # 5. Remove the numbers from the headers: homSap_125 -> homSap
    seqkit replace -p '_[0-9]+$' -r '' ${SELECTION_DIR}/${PREFIX}_codon_aln.fasta > ${SELECTION_DIR}/${PREFIX}_final_aln.fasta

done < ${SELECTION_DIR}/OG_prefix.txt