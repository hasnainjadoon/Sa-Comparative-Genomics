#!/bin/bash

# Prokka annotation for S. anginosus high quality genomes
# Prokka version: 1.14.6
# Author: Hasnain Jadoon

# Paths
GENOME_DIR=~/sa_all/sa_hq_assemblies
OUTPUT_DIR=~/sa_all/sa_prokka_results

# Create output directory
mkdir -p $OUTPUT_DIR

# Annotate each genome
for genome in $GENOME_DIR/*.fna; do

    # Get sample name from filename
    sample=$(basename $genome .fna)

    echo "Annotating: $sample"

    prokka \
        --outdir $OUTPUT_DIR/$sample \
        --prefix $sample \
        --genus Streptococcus \
        --species anginosus \
        --kingdom Bacteria \
        --cpus 8 \
        --force \
        $genome

    echo "Done: $sample"

done

echo "All Sa genomes annotated. Results in: $OUTPUT_DIR"
