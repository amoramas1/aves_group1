#!/bin/bash

PROJECTDIR="$HOME/btec_640/genomics_project"
REPODIR="${PROJECTDIR}/aves_group1"

INPUTDIR="${PROJECTDIR}/input_data"
ANALYSISDIR="${REPODIR}/analysis"
OUTPUTDIR="${REPODIR}/output_data"
SPECIESLIST="${INPUTDIR}/species.txt"

mkdir -p "${INPUTDIR}" "${ANALYSISDIR}" "${OUTPUTDIR}"

while read -r SPECIES
do
    NAME=$(echo "${SPECIES}" | tr ' ' '_')

    datasets download genome taxon "${SPECIES}" --reference --assembly-source RefSeq --include cds,protein --filename "${INPUTDIR}/${NAME}.zip" < /dev/null

    if [ ! -s "${INPUTDIR}/${NAME}.zip" ]
    then
        echo "WARNING: download failed for ${SPECIES}. Skipping..."
        continue
    fi

    unzip -o "${INPUTDIR}/${NAME}.zip" -d "${INPUTDIR}/${NAME}"

    cp "${INPUTDIR}/${NAME}"/ncbi_dataset/data/GCF_*/cds_from_genomic.fna "${INPUTDIR}/${NAME}_cds.fna"
    cp "${INPUTDIR}/${NAME}"/ncbi_dataset/data/GCF_*/protein.faa "${INPUTDIR}/${NAME}_protein.faa"

    echo ">>> ${NAME} done"
done < "${SPECIESLIST}"