#!/bin/bash

# NCBI datasets download for S. anginosus genomes
# datasets version: 18.32.0
# Author: Hasnain Jadoon

# Paths
OUTPUT_DIR=~/sa_all/sa_download
ACCESSION_FILE=~/sa_all/accessions_411.txt

# Create output directory
mkdir -p $OUTPUT_DIR

# Step 1 — Download genomes using accession list
echo "Downloading S. anginosus genomes from NCBI..."
datasets download genome \
    accession \
    --inputfile $ACCESSION_FILE \
    --include genome \
    --filename $OUTPUT_DIR/sa_genomes.zip

# Step 2 — Unzip downloaded genomes
echo "Unzipping genomes..."
unzip $OUTPUT_DIR/sa_genomes.zip \
    -d $OUTPUT_DIR/sa_unpacked

# Step 3 — Copy all .fna files to one folder
echo "Organizing genome files..."
mkdir -p $OUTPUT_DIR/sa_fna_files
find $OUTPUT_DIR/sa_unpacked \
    -name "*.fna" \
    -exec cp {} $OUTPUT_DIR/sa_fna_files/ \;

# Step 4 — Count downloaded genomes
echo "Total genomes downloaded:"
ls $OUTPUT_DIR/sa_fna_files/*.fna | wc -l

echo "Download complete. Genomes in: $OUTPUT_DIR/sa_fna_files"
