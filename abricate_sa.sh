#!/bin/bash

# Abricate virulence factor screening for S. anginosus genomes
# Abricate version: 1.0.1
# Database: VFDB
# Author: Hasnain Jadoon

# Paths
GENOME_DIR=~/sa_all/sa_hq_assemblies
OUTPUT_DIR=~/sa_all/sa_abricate_results

# Create output directory
mkdir -p $OUTPUT_DIR

# Step 1 — Screen each genome against VFDB
echo "Screening S. anginosus genomes against VFDB..."
for genome in $GENOME_DIR/*.fna; do

    sample=$(basename $genome .fna)
    echo "Processing: $sample"

    abricate \
        --db vfdb \
        --minid 80 \
        --mincov 80 \
        $genome \
        > $OUTPUT_DIR/${sample}_vfdb.txt

done

# Step 2 — Summarize all results into one matrix
echo "Generating summary matrix..."
abricate --summary $OUTPUT_DIR/*_vfdb.txt \
    > $OUTPUT_DIR/sa_vfdb_summary_matrix.txt

echo "Virulence factor screening complete. Results in: $OUTPUT_DIR"
echo "Summary matrix: $OUTPUT_DIR/sa_vfdb_summary_matrix.txt"
