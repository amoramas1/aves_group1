## Author: Andres Oramas, Anesu Chapfika, Dhanya Keshava Kumar, Brooke Stewart, Joshua Thomas
## Date: 10/21/2026
## Description: 


PROJECTDIR="$HOME/btec_640/genomics_project"
REPODIR="${PROJECTDIR}/aves_group1"

INPUTDIR="${PROJECTDIR}/input_data"
ANALYSISDIR="${REPODIR}/analysis"
OUTPUTDIR="${REPODIR}/output_data"
DOCDIR="${REPODIR}/docs"
SPECIESCODE="${DOCDIR}/species_code.txt"

while read -r COL1 COL2
do  
    seqkit grep -n -r -p "protein_id=" $INPUTDIR/$COL1/${COL1}_cds.fna | seqkit grep -n -r -v -p "pseudo=true" -p "partial=" >> $ANALYSISDIR/${COL2}_complete.fna

       # seqkit fx2tab -n -l $ANALYSISDIR/${COL2}_complete.fna | awk -F'\t' '{ match($1, /\[gene=[^]]+\]/); gene = substr($1, RSTART+6, RLENGTH-7); split($1, id, " "); print gene "\t" id[1] "\t" $2 }' | sort -t$'\t' -k1,1 -k3,3nr | awk -F'\t' '!seen[$1]++ {print $2}' > $ANALYSISDIR/${COL2}_longest_ids.txt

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

    seqkit grep -f $ANALYSISDIR/${COL2}_longest_ids.txt $ANALYSISDIR/${COL2}_complete.fna > $ANALYSISDIR/${COL2}_longest.fna

done < $SPECIESCODE

while read -r COL1 COL2
do  
# 1. Save the original headers (in the same order as the file)
seqkit fx2tab -n analysis/${COL2}_longest.fna > analysis/${COL2}_original_headers.tmp

# 2. Rename the headers. Start saving your output files with names that make sense for your
seqkit replace -p '.+' -r "${COL2}_{nr}" --nr-width 5 analysis/${COL2}_longest.fna > analysis/${COL2}_longest_ids.fna

# 3. Let's add the new headers to our original headers 
seqkit seq -n analysis/${COL2}_longest_ids.fna > analysis/${COL2}_new_ids.tmp

paste analysis/${COL2}_new_ids.tmp analysis/${COL2}_original_headers.tmp > analysis/${COL2}_headers_index.txt
# A good way to not generate hundreds of files that you dont need in the future, is to delete temprary files such as the original headers and new headers, we just want to keep the final table that has both.

rm analysis/${COL2}_new_ids.tmp analysis/${COL2}_original_headers.tmp

# you can use rm *tmp but I would recomend to avoid using * when you are learning
done < $SPECIESCODE

######
### cat $SPECIESCODE | while read -r  COL1 COL2
### THE CODE
### done

###seqkit translate
mkdir -p analysis/orthofinder/

while read -r COL1 COL2
do
    seqkit translate analysis/${COL2}_new_ids_cds.fna > analysis/orthofinder/${COL2}_new_ids_protein.faa
done < $SPECIESCODE



