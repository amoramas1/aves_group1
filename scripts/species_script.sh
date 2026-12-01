#!/bin/bash

## Author: Andres Oramas, Anesu Chapfika, Dhanya Keshava Kumar, Brooke Stewart, Joshua Thomas
## Date: 10/21/2026
## Description: This script downloads the genome assemblies for a list of species, extracts the coding sequences (CDS) and protein sequences, and generates summary statistics for each species. It also combines assembly metadata into a single file and creates a genome summary table.

# Define Project Directory
PROJECTDIR="$HOME/btec_640/genomics_project"
# Define GitHub Repository Directory
REPODIR="${PROJECTDIR}/aves_group1"
# Define Input, Analysis, and Output Directories
INPUTDIR="${PROJECTDIR}/input_data"
ANALYSISDIR="${REPODIR}/analysis"
OUTPUTDIR="${REPODIR}/output_data"
# Define Species List File
SPECIESLIST="${INPUTDIR}/species.txt"

# Create necessary directories
mkdir -p "${INPUTDIR}" "${ANALYSISDIR}" "${OUTPUTDIR}"

# Read species names from the species list and download genome assemblies, extract CDS and protein sequences
while read -r SPECIES
do
   NAME=$(echo "${SPECIES}" | tr ' ' '_') 
   datasets download genome taxon "${SPECIES}" --reference --assembly-source RefSeq --include cds,protein --filename "${INPUTDIR}/${NAME}.zip"
   unzip -o "${INPUTDIR}/${NAME}.zip" -d "${INPUTDIR}/${NAME}"

   mv "${INPUTDIR}/${NAME}"/ncbi_dataset/data/GCF_*/cds_from_genomic.fna "${INPUTDIR}/${NAME}/${NAME}_cds.fna"
   mv "${INPUTDIR}/${NAME}"/ncbi_dataset/data/GCF_*/protein.faa "${INPUTDIR}/${NAME}/${NAME}_protein.faa"

done < "${SPECIESLIST}"

# Remove the downloaded zip files to save space
rm ${INPUTDIR}/*.zip

# Combine assembly metadata JSONL files from all species into one file
cat ${INPUTDIR}/*/ncbi_dataset/data/assembly_data_report.jsonl > ${OUTPUTDIR}/all_assembly_reports.jsonl
# Convert the combined metadata into a tab-separated genome summary table
dataformat tsv genome --inputfile ${OUTPUTDIR}/all_assembly_reports.jsonl --fields accession,organism-name,assminfo-name,annotinfo-featcount-gene-protein-coding > ${OUTPUTDIR}/genomes_summary.tsv

# Generate summary statistics for the coding sequences (CDS) and protein sequences of all species
seqkit stats --all ${INPUTDIR}/*/*_cds.fna >> ${OUTPUTDIR}/cds_statistics.txt
seqkit stats --all ${INPUTDIR}/*/*_protein.faa >> ${OUTPUTDIR}/protein_statistics.txt