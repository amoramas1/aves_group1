## Author: Andres Oramas, Anesu Chapfika, Dhanya Keshava Kumar, Brooke Stewart, Joshua Thomas
## Date: 10/21/2026
## Description: 


PROJECTDIR="$HOME/btec_640/genomics_project"
REPODIR="${PROJECTDIR}/aves_group1"

INPUTDIR="${PROJECTDIR}/input_data"
ANALYSISDIR="${REPODIR}/analysis"
OUTPUTDIR="${REPODIR}/output_data"
SPECIESCODE="${INPUTDIR}/species_code.txt"

while read -r COL1 COL2
do  
    seqkit grep -n -r -p "protein_id=" $INPUTDIR/$COL1/${COL1}_cds.fna | seqkit grep -n -r -v -p "pseudo=true" -p "partial=" >> $ANALYSISDIR/${COL2}_complete.fna

    ##seqkit fx2tab -n -l $ANALYSISDIR/${COL2}_complete.fna | awk -F'\t' '{ match($1, /\[gene=[^]]+\]/); gene = substr($1, RSTART+6, RLENGTH-7); split($1, id, " "); print gene "\t" id[1] "\t" $2 }' | sort -t$'\t' -k1,1 -k3,3nr | awk -F'\t' '!seen[$1]++ {print $2}' > $ANALYSISDIR/${COL2}_longest_ids.txt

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


######
### cat $SPECIESCODE | while read -r  COL1 COL2
### THE CODE
### done


