## Author: Andres Oramas, Anesu Chapfika, Dhanya Keshava Kumar, Brooke Stewart, Joshua Thomas
## Date: 10/21/2026
## Description: This script extracts the longest isoform for each gene in each species, renames the headers, and translates the nucleotide sequences into protein sequences. The output files are saved in the analysis directory for further analysis.


PROJECTDIR="$HOME/btec_640/genomics_project"
REPODIR="${PROJECTDIR}/aves_group1"

INPUTDIR="${PROJECTDIR}/input_data"
ANALYSISDIR="${REPODIR}/analysis"
OUTPUTDIR="${REPODIR}/output_data"
DOCDIR="${REPODIR}/docs"
# Define the species code file that contains the mapping of species names to their corresponding codes
SPECIESCODE="${DOCDIR}/species_code.txt"

# Create files that contain the longest isoform for each gene in each species, rename the headers, and translate the nucleotide sequences into protein sequences. The output files are saved in the analysis directory for further analysis.
while read -r COL1 COL2
do  
# Extract complete coding sequences
   seqkit grep -n -r -p "protein_id=" $INPUTDIR/$COL1/${COL1}_cds.fna | seqkit grep -n -r -v -p "pseudo=true" -p "partial=" > $ANALYSISDIR/${COL2}_complete.fna
# Identify the longest isoform for each gene
   seqkit fx2tab -n -l "$ANALYSISDIR/${COL2}_complete.fna" \
  | awk -F'\t' '
     {
       match($1, /\[gene=[^]]+\]/)
       gene = substr($1, RSTART+6, RLENGTH-7)
        split($1, id, " ")
        if ($2 > max[gene]) { max[gene] = $2; best[gene] = id[1] }
      }
      END { for (g in best) print best[g] }
    ' > "$ANALYSISDIR/${COL2}_longest_ids.txt"
# Extract the longest isoform sequences
    seqkit grep -f $ANALYSISDIR/${COL2}_longest_ids.txt $ANALYSISDIR/${COL2}_complete.fna > $ANALYSISDIR/${COL2}_longest.fna

done < $SPECIESCODE

# Rename headers and translate sequences
while read -r COL1 COL2
do  
#1. Save the original headers (in the same order as the file)
    seqkit fx2tab -n $ANALYSISDIR/${COL2}_longest.fna > $ANALYSISDIR/${COL2}_original_headers.tmp

#2. Rename the headers. Start saving your output files with names that make sense for your
seqkit replace -p '.+' -r "${COL2}_{nr}" --nr-width 5 $ANALYSISDIR/${COL2}_longest.fna > $ANALYSISDIR/${COL2}_longest_ids.fna

#3. Let's add the new headers to our original headers 
seqkit seq -n $ANALYSISDIR/${COL2}_longest_ids.fna > $ANALYSISDIR/${COL2}_new_ids.tmp

# 4. Combine the original headers and new headers into a single file
paste $ANALYSISDIR/${COL2}_new_ids.tmp $ANALYSISDIR/${COL2}_original_headers.tmp > $ANALYSISDIR/${COL2}_headers_index.txt

# Remove temporary files
rm $ANALYSISDIR/${COL2}_new_ids.tmp $ANALYSISDIR/${COL2}_original_headers.tmp

done < $SPECIESCODE

######
### cat $SPECIESCODE | while read -r  COL1 COL2
### THE CODE
### done

###seqkit translate
# Make a new directory for the Orthofinder results
mkdir -p $ANALYSISDIR/orthofinder/

# Translate nucleotide sequences to protein sequences
while read -r COL1 COL2
do
    seqkit translate $ANALYSISDIR/${COL2}_longest_ids.fna > $ANALYSISDIR/orthofinder/${COL2}_new_ids_protein.faa
done < $SPECIESCODE


