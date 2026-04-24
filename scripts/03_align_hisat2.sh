#!/bin/bash
set -euo pipefail

source config/config.sh

mkdir -p "$ALIGN_DIR"

for r1 in "$TRIMMED_DIR"/*_trimmed_1.fastq; do
    sample=$(basename "$r1" _trimmed_1.fastq)
    r2="$TRIMMED_DIR/${sample}_trimmed_2.fastq"

    sam_out="$ALIGN_DIR/${sample}.sam"
    summary_out="$ALIGN_DIR/${sample}_alignment_summary.txt"

    if [[ ! -f "$r2" ]]; then
        echo "Missing trimmed reverse read for $sample. Skipping."
        continue
    fi

    if [[ -f "$sam_out" ]]; then
        echo "Skipping $sample: alignment SAM already exists."
        continue
    fi

    echo "Aligning $sample with HISAT2..."

    hisat2 \
        --threads "$THREADS" \
        -x "$HISAT2_INDEX" \
        -1 "$r1" \
        -2 "$r2" \
        -S "$sam_out" \
        --add-chrname \
        --summary-file "$summary_out"
done

echo "HISAT2 alignment completed."
