## Author: Andres Oramas, Anesu Chapfika, Dhanya Keshava Kumar, Brooke Stewart, Joshua Thomas
## Date: 10/21/2026
## Description: 


PROJECTDIR="$HOME/btec_640/genomics_project"
REPODIR="${PROJECTDIR}/aves_group1"

INPUTDIR="${PROJECTDIR}/input_data"
ANALYSISDIR="${REPODIR}/analysis"
OUTPUTDIR="${REPODIR}/output_data"
SPECIESCODE="${INPUTDIR}/species_code.txt"

while read -r $SPECIESCODE var2 SPECIES
 seqkit grep -n -r -p "protein_id=" $INPUTDIR/SPECIES/*_cds.fna
do  

    seqkit grep -n -r -v -p "pseudo=true" -p "partial=" > analysis/${SPECIESCODE}_complete.fna

    seqkit fx2tab -n -l analysis/${SPECIESCODE}_complete.fna | awk -F'\t' '{ match($1, /\[gene=[^]]+\]/); gene = substr($1, RSTART+6, RLENGTH-7); split($1, id, " "); print gene "\t" id[1] "\t" $2 }' | sort -t$'\t' -k1,1 -k3,3nr | awk -F'\t' '!seen[$1]++ {print $2}' > analysis/${SPECIESCODE}_longest_ids.txt

    seqkit grep -f analysis/${SPECIESCODE}_longest_ids.txt analysis/${SPECIESCODE}_complete.fna > analysis/${SPECIESCODE}_longest.fna

done < "${SPECIESCODE}"


