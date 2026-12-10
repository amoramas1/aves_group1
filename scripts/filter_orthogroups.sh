
#!/bin/bash
## Filter_Orthogroups.sh
### Description: Filtering orthogroups for potential gene losses in birds and single-copy orthologs across all species
### Date: 2026-11-30
### Author: Joshua Thomas, Andres Oramas, Anesu Chapfika, Dhanya Keshava Kumar, Brooke Stewart

# Define project directory
PROJECT_DIR="$HOME/btec_640/genomics_project/aves_group1"

# Define OrthoFinder directory
ORTHOFINDER_DIR="${PROJECT_DIR}/analysis/orthofinder/OrthoFinder/Orthofinder/OrthoFinder/Results_Oct29/Orthogroups"

# Define output directory
OG_DIR="${PROJECT_DIR}/analysis/orthogroups_lost_in_birds"

# Define input table
OG_TABLE="${ORTHOFINDER_DIR}/Orthogroups.GeneCount.tsv"

# Define species codes file
SPECIES_CODES="${PROJECT_DIR}/docs/species_code.txt"

# Create output directory
mkdir -p "${OG_DIR}"

# Check that input files exist
if [ ! -f "${OG_TABLE}" ]; then
    echo "ERROR: GeneCount file not found"
    exit 1
fi

if [ ! -f "${SPECIES_CODES}" ]; then
    echo "ERROR: Species codes file not found"
    exit 1
fi

# Copy original table
cp "${OG_TABLE}" "${OG_DIR}/COPY_Orthogroups.GeneCount.tsv"

# Remove protein suffix from species headers
PROT_SUFFIX="_protein"

while read -r NAME CODE
do
    # Skip empty lines
    if [ -z "${CODE}" ]; then
        continue
    fi

    sed -i "1s/${CODE}${PROT_SUFFIX}/${CODE}/" \
    "${OG_DIR}/COPY_Orthogroups.GeneCount.tsv"

done < "${SPECIES_CODES}"

# Display updated header
echo "Updated species names:"
head -n 1 "${OG_DIR}/COPY_Orthogroups.GeneCount.tsv"


# Define bird species
SP1="galGal"
SP2="taeGut"
SP3="anaPla"

# Identify potential gene losses in the three bird species

awk -F'\t' -v s1="${SP1}" -v s2="${SP2}" -v s3="${SP3}" '

NR==1 {
    for (COLUMN=2; COLUMN<NF; COLUMN++) {
        if ($COLUMN==s1) c1=COLUMN
        if ($COLUMN==s2) c2=COLUMN
        if ($COLUMN==s3) c3=COLUMN
    }
    print
    next
}

{
    LOST=0

    for (COLUMN=2; COLUMN<NF; COLUMN++)
        if ($COLUMN==0) LOST++
}

LOST==3 && $c1==0 && $c2==0 && $c3==0

' "${OG_DIR}/COPY_Orthogroups.GeneCount.tsv" \
> "${OG_DIR}/putative_OG_lost_in_birds.tsv"


# Identify single-copy orthologs across all species

awk -F'\t' '

NR==1 {
    print
    next
}

{
    SINGLE=0

    for (COLUMN=2; COLUMN<NF; COLUMN++)
        if ($COLUMN==1) SINGLE++
}

SINGLE==15

' "${OG_DIR}/COPY_Orthogroups.GeneCount.tsv" \
> "${OG_DIR}/OG_single_copy_all.tsv"


# Display output information

echo "Analysis complete!"

echo "Potential bird gene losses:"
wc -l "${OG_DIR}/putative_OG_lost_in_birds.tsv"

echo "Single-copy orthologs:"
wc -l "${OG_DIR}/OG_single_copy_all.tsv"