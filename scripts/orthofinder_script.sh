## Author: Andres Oramas, Anesu Chapfika, Dhanya Keshava Kumar, Brooke Stewart, Joshua Thomas
## Date: 11/02/2026
## Description: 

PROJECTDIR="$HOME/btec_640/genomics_project"
REPODIR="${PROJECTDIR}/aves_group1"

INPUTDIR="${PROJECTDIR}/input_data"
ANALYSISDIR="${REPODIR}/analysis"
OUTPUTDIR="${REPODIR}/output_data"
DOCDIR="${REPODIR}/docs"

orthofinder -f  ${ANALYSISDIR}/orthofinder -t 1


## Script to run Orthofinder
# nohup sh scripts/orthofinder_script.sh > orthofinder_logfile.txt 2>&1 &
# top
