
#REMEMBER TO ASSIGN YOUR OWN VARIABLES, THESE VARIABLES ARE JUST AN EXAMPLE


GROUP=mammals #change it if needed
#1. Create the headers of your final table

echo -e "orthogroup\tgene\tbusted_p" > ${SELECTION_DIR}/busted_all_genes_${GROUP}.tsv

##This commands are for a single file, convert this to a LOOP and assign the variables to substitute OG0000...
#OPEN THE LOOP 
 while...
   # Get the p-value for each gene, from the BUSTED outtput 
   P=$(jq -r '."test results"."p-value"' ${YOUR_PATH}/OG00000_busted.json) #OG00000 Is just an example, make this into a loop (i.e. use variables)
 # Get the gene name (column 3 of the gene table ${GENE_TABLE})

   GENE=$(grep -w "^${OGVARIABLE}" ${PATH_GENE_TABLE}/${GENE_TABLE} | awk '{print $3}') #Check that in your table column 3 is actually the gene id
   echo -e "${OGVARIABLE}\t${GENE}\t${P}" >> ${YOUR_PATH}/busted_all_genes_${GROUP}.tsv

  done ... #CLOSE THE LOOP 
#After the loop, filter the genes with evidence of positive selection (p < 0.05)


awk -F'\t' 'NR==1 || $3 < 0.05' ${YOUR_PATH}/busted_all_genes_${GROUP}.tsv > ${YOUR_PATH}/busted_selected_${GROUP}.tsv
