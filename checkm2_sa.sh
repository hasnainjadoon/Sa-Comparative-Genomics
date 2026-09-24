#!/bin/bash

# CheckM2 quality assessment for S. anginosus genomes
# CheckM2 version: 1.1.0
# Author: Hasnain Jadoon

# Paths
GENOME_DIR=~/sa_all/sa_download/sa_fna_files
OUTPUT_DIR=~/sa_all/checkm2_sa_results

# Create output directory
mkdir -p $OUTPUT_DIR

# Run CheckM2
echo "Running CheckM2 quality assessment for S. anginosus genomes..."
checkm2 predict \
    --input $GENOME_DIR \
    --output-directory $OUTPUT_DIR \
    --extension fna \
    --threads 16 \
    --force

# Step 2 — Filter high quality genomes
# Completeness >90% and Contamination <5%
echo "Filtering high quality genomes..."
awk -F'\t' 'NR==1 || ($2 > 90 && $3 < 5)' \
    $OUTPUT_DIR/quality_report.tsv \
    > $OUTPUT_DIR/sa_high_quality.tsv

# Step 3 — Count high quality genomes
echo "Total genomes passed QC:"
tail -n +2 $OUTPUT_DIR/sa_high_quality.tsv | wc -l

# Step 4 — Copy high quality genomes to separate folder
mkdir -p ~/sa_all/sa_hq_assemblies

while IFS=$'\t' read -r genome rest; do
    if [ "$genome" != "Name" ]; then
        cp $GENOME_DIR/${genome}.fna ~/sa_all/sa_hq_assemblies/ 2>/dev/null
    fi
done < $OUTPUT_DIR/sa_high_quality.tsv

echo "High quality genomes copied to: ~/sa_all/sa_hq_assemblies"
echo "CheckM2 QC complete. Results in: $OUTPUT_DIR"
