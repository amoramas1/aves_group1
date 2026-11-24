## selection_analysis.sh

## Author: Andres Oramas, Anesu Chapfika, Dhanya Keshava Kumar, Brooke Stewart, Joshua Thomas
## Date: 11/23/2026
## Description: 
## This script answers the question: "Are there any genes that are under positive selection in the avian lineage?" by performing a selection analysis on the codon alignments and phylogenetic trees generated in the alignment steps.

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

ALNOUT="_codon_alignment_final.fasta" 
TREE="${REPODIR}/aves_tree.nwk"
SELECTIONOUT="_busted.json"
CPU=2

mkdir -p $SELECTIONOUT

while read -r COL1 COL2 COL3
do
    hyphy CPU=2 busted \
   --alignment ${COL1}_${COL3}${ALNOUT} \
   --tree ${TREE} \
   --branches Foreground \
   --output ${COL1}_${COL3}${SELECTIONOUT}
done < ${DOCDIR}/final_table.txt
