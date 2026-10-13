WORKDIR=genomics_projects
INPUTDIR=input_data
OUTPUTDIR=aves_group1/output_data
ANALYSISDIR=aves_group1/analysis 

#SPECIES=("Homo sapiens" "Mus musculus" "Bos taurus" "Gallus gallus" "Taeniopygia guttata" "Anas platyrhynchos" "Anolis carolinensis" "Alligator mississippiensis" "Chrysemys picta" "Xenopus tropicalis" "Rana temporaria" "Bufo bufo" "Danio rerio" "Oryzias latipes" "Takifugu rubripes")

while read -r SPECIES
do 
    datasets download genome taxon ${SPECIES} --reference --assembly-source RefSeq --include cds,protein --filename "$INPUTDIR/${SPECIES}.zip"
    unzip "$INPUTDIR/${SPECIES}.zip" -d "$INPUTDIR/${SPECIES}"
done < $INPUTDIR/species.txt   