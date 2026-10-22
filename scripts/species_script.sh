WORKDIR=genomics_projects
INPUTDIR=input_data
OUTPUTDIR=aves_group1/output_data
ANALYSISDIR=aves_group1/analysis 

#SPECIES=("Homo sapiens" "Mus musculus" "Bos taurus" "Gallus gallus" "Taeniopygia guttata" "Anas platyrhynchos" "Anolis carolinensis" "Alligator mississippiensis" "Chrysemys picta" "Xenopus tropicalis" "Rana temporaria" "Bufo bufo" "Danio rerio" "Oryzias latipes" "Takifugu rubripes")

while read -r SPECIES
do 
    NAME=$(echo "${SPECIES}" | tr ' ' '_')
    datasets download genome taxon "${SPECIES}" --reference --assembly-source RefSeq --include cds,protein --filename "$INPUTDIR/${SPECIES}.zip"
    unzip -o "$INPUTDIR/${SPECIES}.zip" -d "$INPUTDIR/${NAME}"
    mv "$INPUTDIR/${NAME}"/ncbi_dataset/data/GCF_*/cds_from_genomic.fna "$INPUTDIR/${NAME}_cds.fna"
    mv "$INPUTDIR/${NAME}"/ncbi_dataset/data/GCF_*/protein.faa "$INPUTDIR/${NAME}_protein.faa"
done < $INPUTDIR/species.txt   
cd $INPUTDIR
rm -r *.zip

# Step 2: combine the metadata of all species and make a summary table
cat $INPUTDIR/*/ncbi_dataset/data/assembly_data_report.jsonl > $OUTPUTDIR/all_assembly_reports.jsonl

dataformat tsv genome --inputfile $OUTPUTDIR/all_assembly_reports.jsonl --fields accession,organism-name,assminfo-name,annotinfo-featcount-gene-protein-coding > $OUTPUTDIR/genomes_summary.tsv