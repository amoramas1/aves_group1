Genomics Project: Searching for Lineage-Specific Adaptations in Vertebrates
___________________________________________________________
Authors: Dhanya, Brooke, Anesu, Joshua, Andrès
___________________________________________________________
Date: 7 October 2026
___________________________________________________________
> The list of species we are looking at for our genomics project
Species
>- Homo sapiens
>- Mus musculus
>- Bos taurus
>- Gallus gallus
>- Taeniopygia guttata
>- Anas platyrhynchos
>- Anolis carolinensis
>- Alligator mississippiensis
>- Chrysemys picta
>- Xenopus tropicalis
>- Rana temporaria
>- Bufo bufo
>- Danio rerio
>- Oryzias latipes
>- Talifugu rubripes

### genome_project_02
___________________________________________________________

## Project Question❓
*Which genes show evidence of adaptive evolution (positive selection) in each of the five major vertebrate groups, and which genes may have been lost in only one group?*
## 🔭Our focus is on "aves" for this project
### Our pipeline design

>To build a **pipeline**: a series of connected scripts, where the output of one step is the input of the next one.

#### 1. **Orthology inference (OrthoFinder):** identify groups of orthologous genes across our 15 species.
#### 2. **Single-copy orthologs:** keep only the genes present as **one copy** in **all** species, so we compare equivalent genes.
#### 3. **Alignments:** align the sequences of each ortholog (protein and codon alignments).
#### 4. **Selection analysis:** detect candidate genes with more amino acid-changing mutations (nonsynonymous, dN) than silent mutations (synonymous, dS) than we would expect under neutral evolution (dN/dS > 1) in your focal group.
#### 5. **Validation:**
- Genes under positive selection: add orthologs from at least 10 more species of your group and repeat the alignment and selection analysis. Are they still under selection?
- Candidate gene losses: genes present in the other groups but absent in yours. We will run a **preliminary** BLAST search against more species of your group to check whether the gene is really absent.

>### We are assigning variables for easier workflow
>- Our directories
>#### WORKDIR=genomics_projects
>#### INPUTDIR=input_data
>#### OUTPUTDIR=aves_group1/output_data
>#### ANALYSISDIR=aves_group1/analysis
> 


SPECIES=("Homo sapiens" "Mus musculus" "Bos taurus" "Gallus gallus" "Taeniopygia guttata" "Anas platyrhynchos" "Anolis carolinensis" "Alligator mississippiensis" "Chrysemys picta" "Xenopus tropicalis" "Rana temporaria" "Bufo bufo" "Danio rerio" "Oryzias latipes" "Takifugu rubripes")

## Step 1: Create a loop to do the following tasks for the species mentioned above in the beginning of the md file:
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

## Step 2: combine the metadata of all species and make a summary table. Get the accession number from each species, using the metadata from NCBI. 

```bash
cat $INPUTDIR/*/ncbi_dataset/data/assembly_data_report.jsonl > $OUTPUTDIR/all_assembly_reports.jsonl
```
cat is basically cantation of the metadata (combining different files)

Using the NCBI Datasets command-line tool (dataformat) to parse a JSON line (.jsonl) file containing genomic data and extract specific fields into a tab-separated values (.tsv) file.

```bash
dataformat tsv genome --inputfile $OUTPUTDIR/all_assembly_reports.jsonl --fields accession,organism-name,assminfo-name,annotinfo-featcount-gene-protein-coding > $OUTPUTDIR/genomes_summary.tsv
```

> 💡Syntax for cat: cat input_dir > output_dir/file_name



## **Table 1**
| Class | Species | Common name | Accession Number
| --- | --- | --- | --- |
| Mammals | *Homo sapiens* | Human | GCF_000001405.40
| | *Mus musculus* | Mouse | GCF_000001635.27
| | *Bos taurus* | Cow | GCF_002263795.3
| Birds | *Gallus gallus* | Chicken | GCF_016699485.2
| | *Taeniopygia guttata* | Zebra finch | GCF_048771995.1
| | *Anas platyrhynchos* | Mallard duck | GCF_047663525.1
| Reptiles | *Anolis carolinensis* | Green anole lizard | GCF_035594765.1
| | *Alligator mississippiensis* | American alligator | GCF_030867095.1
| | *Chrysemys picta* | Painted turtle | GCF_011386835.1
| Amphibians | *Xenopus tropicalis* | Western clawed frog | GCF_000004195.1
| | *Rana temporaria* | Common frog | GCF_905171775.1
| | *Bufo bufo* | Common toad | GCF_905171765.1
| Fishes | *Danio rerio* | Zebrafish | GCF_052040795.2
| | *Oryzias latipes* | Medaka | GCF_053564925.1
| | *Takifugu rubripes* | Pufferfish |



## Step 3: Using seqkit for retriving statistics information for protein and cds files. Information like format, type, number of sequences and length of sequences can be obtained
`seqkit` is a bioinformatic tool that is designed to maipulate and edit your fasta and fastq files. This tool authomatize many important tasks such as change headers, rename files, get basic statiscs, split fasta files in similar lenght etc etc.

`stats` is a command for basic operation for retrieving simple statistics of Fasta/fastq files

> Syntax: seqkit stats [flags]
Flags:
  >- -N, --N strings            other N50-like stats. value range [0, 100], multiple values supported,
  e.g., -N 50,90 or -N 50 -N 90
  >- -a, --all                  all statistics, including quartiles of seq length, sum_gap, N50
  >- -b, --basename             only output basename of files
  >- -E, --fq-encoding string   fastq quality encoding. available values: 'sanger', 'solexa','illumina-1.3+','illumina-1.5+', 'illumina-1.8+'. (default "sanger")
  >- -G, --gap-letters string   gap letters (default "- .")
  >- -h, --help                 help for stats
  >- -e, --skip-err             skip error, only show warning message
  >- -S, --skip-file-check      skip input file checking when given files or a file list.
  >- -i, --stdin-label string   label for replacing default "-" for stdin (default "-")
  >- -T, --tabular              output in machine-friendly tabular format

## step by step tutorial of how to run `seqkit stats` in your data using a loop.





## **Table 2a: cds_statistics**

| File | Format | Type | num_seqs | sum_len | min_len | avg_len | max_len | Q1 | Q2 | Q3 | sum_gap | N50 | N50_num | Q20(%) | Q30(%) | AvgQual | GC(%) | sum_n |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| */data/btec_640/genomics_project/input_data/Alligator_mississippiensis/Alligator_mississippiensis_cds.fna* | FASTA | DNA | 48,217 | 100,115,535 | 96 | 2,076.4 | 104,151 | 960 | 1,512 | 2,511 | 0 | 2,718 | 2,173 | 0 | 0 | 0 | 50.00 | 0 |
| */data/btec_640/genomics_project/input_data/Anas_platyrhynchos/Anas_platyrhynchos_cds.fna* | FASTA | DNA | 53,105 | 123,970,128 | 96 | 2,334.4 | 105,759 | 1,035 | 1,671 | 2,838 | 0 | 3,150 | 2,344 | 0 | 0 | 0 | 50.13 | 0 |
| */data/btec_640/genomics_project/input_data/Anolis_carolinensis/Anolis_carolinensis_cds.fna* | FASTA | DNA | 47,477 | 104,985,948 | 96 | 2,211.3 | 100,749 | 996 | 1,581 | 2,661 | 0 | 2,934 | 2,248 | 0 | 0 | 0 | 48.58 | 0 |
| */data/btec_640/genomics_project/input_data/Bos_taurus/Bos_taurus_cds.fna* | FASTA | DNA | 64,900 | 133,203,668 | 87 | 2,052.4 | 106,266 | 942 | 1,506 | 2,493 | 0 | 2,712 | 2,326 | 0 | 0 | 0 | 53.22 | 0 |
| */data/btec_640/genomics_project/input_data/Bufo_bufo/Bufo_bufo_cds.fna* | FASTA | DNA | 38,156 | 81,652,685 | 96 | 2,140.0 | 101,790 | 924 | 1,449 | 2,370 | 0 | 2,799 | 2,031 | 0 | 0 | 0 | 46.80 | 0 |
| */data/btec_640/genomics_project/input_data/Chrysemys_picta/Chrysemys_picta_cds.fna* | FASTA | DNA | 85,103 | 185,644,893 | 96 | 2,181.4 | 113,307 | 1,005 | 1,569 | 2,628 | 0 | 2,856 | 2,696 | 0 | 0 | 0 | 48.83 | 30 |
| */data/btec_640/genomics_project/input_data/Danio_rerio/Danio_rerio_cds.fna* | FASTA | DNA | 94,111 | 216,615,131 | 33 | 2,301.7 | 95,364 | 975 | 1,602 | 2,874 | 0 | 3,243 | 2,791 | 0 | 0 | 0 | 50.48 | 0 |
| */data/btec_640/genomics_project/input_data/Gallus_gallus/Gallus_gallus_cds.fna* | FASTA | DNA | 68,754 | 151,270,192 | 96 | 2,200.2 | 106,392 | 990 | 1,581 | 2,640 | 0 | 2,880 | 2,454 | 0 | 0 | 0 | 49.84 | 0 |
| */data/btec_640/genomics_project/input_data/Homo_sapiens/Homo_sapiens_cds.fna* | FASTA | DNA | 146,337 | 298,877,873 | 8 | 2,042.4 | 107,976 | 930 | 1,515 | 2,499 | 0 | 2,703 | 2,823 | 0 | 0 | 0 | 51.19 | 4 |
| */data/btec_640/genomics_project/input_data/Mus_musculus/Mus_musculus_cds.fna* | FASTA | DNA | 98,005 | 199,844,443 | 9 | 2,039.1 | 106,392 | 903 | 1,458 | 2,481 | 0 | 2,757 | 2,732 | 0 | 0 | 0 | 51.83 | 0 |
| */data/btec_640/genomics_project/input_data/Oryzias_latipes/Oryzias_latipes_cds.fna* | FASTA | DNA | 62,289 | 156,991,137 | 96 | 2,520.4 | 83,748 | 1,092 | 1,788 | 3,090 | 0 | 3,447 | 2,737 | 0 | 0 | 0 | 53.16 | 0 |
| */data/btec_640/genomics_project/input_data/Taeniopygia_guttata/Taeniopygia_guttata_cds.fna* | FASTA | DNA | 47,641 | 112,134,734 | 96 | 2,353.7 | 105,687 | 1,023 | 1,668 | 2,880 | 0 | 3,231 | 2,218 | 0 | 0 | 0 | 51.49 | 0 |
| */data/btec_640/genomics_project/input_data/Takifugu_rubripes/Takifugu_rubripes_cds.fna* | FASTA | DNA | 46,842 | 104,204,274 | 96 | 2,224.6 | 95,370 | 996 | 1,582.5 | 2,667 | 0 | 2,958 | 2,275 | 0 | 0 | 0 | 54.14 | 0 |
| */data/btec_640/genomics_project/input_data/Xenopus_tropicalis/Xenopus_tropicalis_cds.fna* | FASTA | DNA | 44,634 | 96,149,612 | 96 | 2,154.2 | 100,485 | 921 | 1,473 | 2,538 | 0 | 2,949 | 2,203 | 0 | 0 | 0 | 46.52 | 0 |




## **Table 2b: protein_statistics**

| File | Format | Type | num_seqs | sum_len | min_len | avg_len | max_len | Q1 | Q2 | Q3 | sum_gap | N50 | N50_num | Q20(%) | Q30(%) | AvgQual | GC(%) | sum_n |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| */data/btec_640/genomics_project/input_data/Alligator_mississippiensis/Alligator_mississippiensis_protein.faa* | FASTA | Protein | 48,040 | 33,294,347 | 31 | 693.1 | 34,716 | 321 | 504 | 838 | 0 | 906 | 2,172 | 0 | 0 | 0 | 0 | 320 |
| */data/btec_640/genomics_project/input_data/Anas_platyrhynchos/Anas_platyrhynchos_protein.faa* | FASTA | Protein | 53,083 | 41,266,546 | 31 | 777.4 | 35,252 | 344 | 556 | 945 | 0 | 1,050 | 2,341 | 0 | 0 | 0 | 0 | 533 |
| */data/btec_640/genomics_project/input_data/Anolis_carolinensis/Anolis_carolinensis_protein.faa* | FASTA | Protein | 47,443 | 34,965,757 | 31 | 737 | 33,582 | 331 | 527 | 887 | 0 | 978 | 2,245 | 0 | 0 | 0 | 0 | 144 |
| */data/btec_640/genomics_project/input_data/Bos_taurus/Bos_taurus_protein.faa* | FASTA | Protein | 64,745 | 44,315,024 | 28 | 684.5 | 35,421 | 313 | 502 | 831 | 0 | 904 | 2,326 | 0 | 0 | 0 | 0 | 1,014 |
| */data/btec_640/genomics_project/input_data/Bufo_bufo/Bufo_bufo_protein.faa* | FASTA | Protein | 38,109 | 27,172,533 | 31 | 713 | 33,929 | 308 | 482 | 790 | 0 | 932 | 2,026 | 0 | 0 | 0 | 0 | 903 |
| */data/btec_640/genomics_project/input_data/Chrysemys_picta/Chrysemys_picta_protein.faa* | FASTA | Protein | 85,016 | 61,780,239 | 31 | 726.7 | 37,768 | 335 | 522 | 875 | 0 | 952 | 2,695 | 0 | 0 | 0 | 0 | 617 |
| */data/btec_640/genomics_project/input_data/Danio_rerio/Danio_rerio_protein.faa* | FASTA | Protein | 94,068 | 72,110,901 | 25 | 766.6 | 31,787 | 324 | 533 | 958 | 0 | 1,080 | 2,789 | 0 | 0 | 0 | 0 | 233 |
| */data/btec_640/genomics_project/input_data/Gallus_gallus/Gallus_gallus_protein.faa* | FASTA | Protein | 68,683 | 50,355,184 | 31 | 733.2 | 35,463 | 330 | 527 | 879 | 0 | 961 | 2,453 | 0 | 0 | 0 | 0 | 162 |
| */data/btec_640/genomics_project/input_data/Homo_sapiens/Homo_sapiens_protein.faa* | FASTA | Protein | 136,807 | 94,737,518 | 12 | 692.5 | 35,991 | 316 | 514 | 842 | 0 | 909 | 2,800 | 0 | 0 | 0 | 0 | 24 |
| */data/btec_640/genomics_project/input_data/Mus_musculus/Mus_musculus_protein.faa* | FASTA | Protein | 97,339 | 66,453,054 | 25 | 682.7 | 35,463 | 303 | 488 | 829 | 0 | 919 | 2,731 | 0 | 0 | 0 | 0 | 50 |
| */data/btec_640/genomics_project/input_data/Oryzias_latipes/Oryzias_latipes_protein.faa* | FASTA | Protein | 62,241 | 52,260,064 | 31 | 839.6 | 27,915 | 363 | 595 | 1,030 | 0 | 1,149 | 2,735 | 0 | 0 | 0 | 0 | 63 |
| */data/btec_640/genomics_project/input_data/Taeniopygia_guttata/Taeniopygia_guttata_protein.faa* | FASTA | Protein | 47,631 | 37,328,594 | 31 | 783.7 | 35,228 | 340 | 556 | 959 | 0 | 1,076 | 2,220 | 0 | 0 | 0 | 0 | 606 |
| */data/btec_640/genomics_project/input_data/Takifugu_rubripes/Takifugu_rubripes_protein.faa* | FASTA | Protein | 46,771 | 34,678,226 | 31 | 741.4 | 31,789 | 332 | 527 | 889 | 0 | 987 | 2,276 | 0 | 0 | 0 | 0 | 519 |
| */data/btec_640/genomics_project/input_data/Xenopus_tropicalis/Xenopus_tropicalis_protein.faa* | FASTA | Protein | 44,556 | 32,002,685 | 31 | 718.3 | 33,494 | 307 | 491 | 846 | 0 | 984 | 2,200 | 0 | 0 | 0 | 0 | 161 |