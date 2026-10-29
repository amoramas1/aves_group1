#!/bin/bash

## Author: Andres Oramas, Anesu Chapfika, Dhanya Keshava Kumar, Brooke Stewart, Joshua Thomas
## Date: 10/21/2026
## Description: This script downloads the genome assemblies for a list of species, extracts the coding sequences (CDS) and protein sequences, and generates summary statistics for each species. It also combines assembly metadata into a single file and creates a genome summary table.

PROJECTDIR="$HOME/btec_640/genomics_project"
REPODIR="${PROJECTDIR}/aves_group1"

INPUTDIR="${PROJECTDIR}/input_data"
ANALYSISDIR="${REPODIR}/analysis"
OUTPUTDIR="${REPODIR}/output_data"
SPECIESLIST="${INPUTDIR}/species.txt"

mkdir -p "${INPUTDIR}" "${ANALYSISDIR}" "${OUTPUTDIR}"

while read -r SPECIES
do
<<<<<<< HEAD
   NAME=$(echo "${SPECIES}" | tr ' ' '_') 

   datasets download genome taxon "${SPECIES}" --reference --assembly-source RefSeq --include cds,protein --filename "${INPUTDIR}/${NAME}.zip"
   unzip -o "${INPUTDIR}/${NAME}.zip" -d "${INPUTDIR}/${NAME}"

   mv "${INPUTDIR}/${NAME}"/ncbi_dataset/data/GCF_*/cds_from_genomic.fna "${INPUTDIR}/${NAME}/${NAME}_cds.fna"
   mv "${INPUTDIR}/${NAME}"/ncbi_dataset/data/GCF_*/protein.faa "${INPUTDIR}/${NAME}/${NAME}_protein.faa"

done < "${SPECIESLIST}"

=======
    NAME=$(echo "${SPECIES}" | tr ' ' '_') 

    datasets download genome taxon "${SPECIES}" --reference --assembly-source RefSeq --include cds,protein --filename "${INPUTDIR}/${NAME}.zip"
      unzip -o "${INPUTDIR}/${NAME}.zip" -d "${INPUTDIR}/${NAME}"

    mv "${INPUTDIR}/${NAME}"/ncbi_dataset/data/GCF_*/cds_from_genomic.fna "${INPUTDIR}/${NAME}/${NAME}_cds.fna"
    mv "${INPUTDIR}/${NAME}"/ncbi_dataset/data/GCF_*/protein.faa "${INPUTDIR}/${NAME}/${NAME}_protein.faa"
done < "${SPECIESLIST}"

>>>>>>> e2eb890d6b9d12c9d60058c3f41dc231e5057f8e
rm ${INPUTDIR}/*.zip

# Combine assembly metadata JSONL files from all species into one file
cat ${INPUTDIR}/*/ncbi_dataset/data/assembly_data_report.jsonl > ${OUTPUTDIR}/all_assembly_reports.jsonl
# Convert the combined metadata into a tab-separated genome summary table
dataformat tsv genome --inputfile ${OUTPUTDIR}/all_assembly_reports.jsonl --fields accession,organism-name,assminfo-name,annotinfo-featcount-gene-protein-coding > ${OUTPUTDIR}/genomes_summary.tsv

seqkit stats --all ${INPUTDIR}/*/*_cds.fna >> ${OUTPUTDIR}/cds_statistics.txt
seqkit stats --all ${INPUTDIR}/*/*_protein.faa >> ${OUTPUTDIR}/protein_statistics.txt