#!/bin/bash

# eggNOG-mapper functional annotation for S. anginosus genomes
# eggNOG-mapper version: 2.1.13
# eggNOG DB version: 5.0.2
# Input: Prokka protein sequences (.faa)
# Author: Hasnain Jadoon

# Paths
PROKKA_DIR=~/sa_all/sa_prokka_results
OUTPUT_DIR=~/sa_all/sa_eggnog_results
COMBINED_FAA=$OUTPUT_DIR/all_sa_proteins.faa

# Create output directory
mkdir -p $OUTPUT_DIR

# Step 1 — Combine all Prokka .faa files into one
echo "Combining all S. anginosus protein sequences..."
cat $PROKKA_DIR/*/*.faa > $COMBINED_FAA
echo "Total proteins: $(grep -c '>' $COMBINED_FAA)"

# Step 2 — Run eggNOG-mapper
echo "Running eggNOG-mapper functional annotation..."
emapper.py \
    -i $COMBINED_FAA \
    --itype proteins \
    -o sa_eggnog \
    --output_dir $OUTPUT_DIR \
    --cpu 16 \
    --dbmem \
    --go_evidence non-electronic \
    --target_orthologs all \
    --seed_ortholog_evalue 0.001 \
    --seed_ortholog_score 60 \
    --override

echo "eggNOG-mapper annotation complete. Results in: $OUTPUT_DIR"
