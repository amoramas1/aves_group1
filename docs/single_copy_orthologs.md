Genomics Project: Searching for Lineage-Specific Adaptations in Vertebrates
##################################################
Authors: Dhanya, Brooke, Anesu, Joshua, Andrès
##################################################
Date: 7 October 2026
##################################################
>- The list of species we are looking at for our genomics project
Species
- Homo sapiens
- Mus musculus
- Bos taurus
- Gallus gallus
- Taeniopygia guttata
- Anas platyrhynchos
- Anolis carolinensis
- Alligator mississippiensis
- Chrysemys picta
- Xenopus tropicalis
- Rana temporaria
- Bufo bufo
- Danio rerio
- Oryzias latipes
- Talifugu rubripes

## Project Question:
*Which genes show evidence of adaptive evolution (positive selection) in each of the five major vertebrate groups, and which genes may have been lost in only one group?*
## Our focus is on "aves" for this project
### Our pipeline design

>To build a **pipeline**: a series of connected scripts, where the output of one step is the input of the next one.

## 1. **Orthology inference (OrthoFinder):** identify groups of orthologous genes across our 15 species.
# 2. **Single-copy orthologs:** keep only the genes present as **one copy** in **all** species, so we compare equivalent genes.
#3. **Alignments:** align the sequences of each ortholog (protein and codon alignments).
## 4. **Selection analysis:** detect candidate genes with more amino acid-changing mutations (nonsynonymous, dN) than silent mutations (synonymous, dS) than we would expect under neutral evolution (dN/dS > 1) in your focal group.
## 5. **Validation:**
- Genes under positive selection: add orthologs from at least 10 more species of your group and repeat the alignment and selection analysis. Are they still under selection?
- Candidate gene losses: genes present in the other groups but absent in yours. We will run a **preliminary** BLAST search against more species of your group to check whether the gene is really absent.

We are assigning variables for easier workflow
- Our directories
## WORKDIR=genomics_projects
## INPUTDIR=input_data
## OUTPUTDIR=aves_group1/output_data
## ANALYSISDIR=aves_group1/analysis 

SPECIES=("Homo sapiens" "Mus musculus" "Bos taurus" "Gallus gallus" "Taeniopygia guttata" "Anas platyrhynchos" "Anolis carolinensis" "Alligator mississippiensis" "Chrysemys picta" "Xenopus tropicalis" "Rana temporaria" "Bufo bufo" "Danio rerio" "Oryzias latipes" "Takifugu rubripes")

# Step 1: Create a loop to do the following tasks for the species mentioned above in the beginning of the md file:
- To download genomic data from NCBI with `datasets`, choosing only the files needed and unzip the file. 
The datasets syntax we include the following: 
1. `genome taxon "SPECIES NAME"` asks for the genome of a species by its name. Use quotes, because the name has a space!
2. `--reference` gives only the **reference genome** of that species. 
3. `--assembly-source RefSeq` asks for the RefSeq (`GCF_`) version of the genome, the one annotated by NCBI. 
4. `--include` chooses the files. The default is `genome`, so if you don't use `--include` you download the **whole genome 
- To rename the files cds.fna and protein.faa for the respective species
- To remove the original zip file

**The logic** of the workflow is first we are replacing the file names saved with space in between with '_' for easier workflow
Then we download genome using datasets software 
The downloaded files are zip files and we need to unzip files using unzip
Since each species downloaded have a cds.fna and protein.faa file and we need to rename them to the spp. specific using mv 


```bash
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
```

# Step 2: combine the metadata of all species and make a summary table. Get the accession number from each species, using the metadata from NCBI. 

```bash
cat $INPUTDIR/*/ncbi_dataset/data/assembly_data_report.jsonl > $OUTPUTDIR/all_assembly_reports.jsonl
```
cat is basically cantation of the metadata (combining different files)

Using the NCBI Datasets command-line tool (dataformat) to parse a JSON line (.jsonl) file containing genomic data and extract specific fields into a tab-separated values (.tsv) file.

```bash
dataformat tsv genome --inputfile $OUTPUTDIR/all_assembly_reports.jsonl --fields accession,organism-name,assminfo-name,annotinfo-featcount-gene-protein-coding > $OUTPUTDIR/genomes_summary.tsv
```

> Syntax for cat: cat input_dir > output_dir/file_name

# Step 3: Using seqkit for retriving statistics information for protein and cds files. Information like format, type, number of sequences and length of sequences can be obtained
`seqkit` is a bioinformatic tool that is designed to maipulate and edit your fasta and fastq files. This tool authomatize many important tasks such as change headers, rename files, get basic statiscs, split fasta files in similar lenght etc etc.

`stats` is a command for basic operation for retrieving simple statistics of Fasta/fastq files


- Start exploring and understanding `seqkit` tool, [documentation](https://bioinf.shenwei.me/seqkit/) to manipulate your data. 
- Rename the files and the fasta headers using `seqkit`, get your file statiscs with `seqtkit`