#!/bin/bash

# Panaroo pangenome analysis for S. anginosus high quality genomes
# Panaroo version: 1.5.2
# Clean mode: strict (genome completeness >90%)
# Author: Hasnain Jadoon

# Paths
GFF_DIR=~/sa_all/sa_prokka_results
OUTPUT_DIR=~/sa_all/sa_panaroo_results

# Create output directory
mkdir -p $OUTPUT_DIR

# Collect all GFF files from Prokka output
GFF_FILES=$(find $GFF_DIR -name "*.gff" | tr '\n' ' ')

# Run Panaroo
panaroo \
    -i $GFF_FILES \
    -o $OUTPUT_DIR \
    --clean-mode strict \
    --alignment core \
    --aligner mafft \
    --core_threshold 0.99 \
    --min_trailing_support 2 \
    --remove-invalid-genes \
    -t 16 \
    --verbose

echo "Panaroo pangenome analysis complete. Results in: $OUTPUT_DIR"
