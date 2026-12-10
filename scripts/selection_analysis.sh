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

# ALNOUT="${ANALYSISDIR}/codon_alignments" # FOLDER with the *_final_aln.fasta files 
ALNOUT="${ANALYSISDIR}/selection_analysis/Brooke"
TREE="${REPODIR}/aves_tree.nwk" # labelled bird species tree
SELECTIONOUT="${ANALYSISDIR}/busted" # FOLDER for the BUSTED .json results
CPU=2 # HyPhy uses ALL CPUs if not set


# mkdir -p ${ANALYSISDIR}/busted

# Run BUSTED on each gene in the final table
while read -r CODE OG GENE
do
    hyphy CPU=2 busted \
   --alignment ${ALNOUT}/${OG}_final_aln.fasta \
   --tree ${TREE} \
   --branches Foreground \
   --output ${SELECTIONOUT}/${OG}_busted.json
done < ${DOCDIR}/final_table.txt
