
#REMEMBER TO ASSIGN YOUR OWN VARIABLES, THESE VARIABLES ARE JUST AN EXAMPLE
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
BUSTED_DIR="${SELECTION_DIR}/busted"
# Define the directory for the selection analysis output in nucleotides
CDS_DIR=${SELECTION_DIR}/nucleotides

GROUP=aves #change it if needed
#1. Create the headers of your final table

echo -e "/data/btec_640/genomics_project/aves_group1/analysis/busted" > ${SELECTION_DIR}/busted_all_genes_${GROUP}.tsv

##This commands are for a single file, convert this to a LOOP and assign the variables to substitute OG0000...
#OPEN THE LOOP 
 while read SPC OG GENE
 do

   # Get the p-value for each gene, from the BUSTED outtput 
   P=$(jq -r '."test results"."p-value"' ${BUSTED_DIR}/${OG}_busted.json) #OG00000 Is just an example, make this into a loop (i.e. use variables)
 # Get the gene name (column 3 of the gene table ${GENE_TABLE})

   GENE=$(grep -w "^${OG}" ${DOCDIR}/final_table.txt | awk '{print $3}') #Check that in your table column 3 is actually the gene id
   echo -e "${OG}\t${GENE}\t${P}" >> ${SELECTION_DIR}/busted_all_genes_${GROUP}.tsv

  done < ${DOCDIR}/final_table.txt #This is the file with the list of OGs, make sure to use the correct path
#After the loop, filter the genes with evidence of positive selection (p < 0.05)


awk -F'\t' 'NR==1 || $3 < 0.05' ${SELECTION_DIR}/busted_all_genes_${GROUP}.tsv > ${SELECTION_DIR}/busted_selected_${GROUP}.tsv
