#!/bin/bash
set -euo pipefail

source config/config.sh

mkdir -p "$TRIMMED_DIR"

for r1 in "$FASTQ_DIR"/*_1.fastq; do
    sample=$(basename "$r1" _1.fastq)
    r2="$FASTQ_DIR/${sample}_2.fastq"

    trimmed_r1="$TRIMMED_DIR/${sample}_trimmed_1.fastq"
    trimmed_r2="$TRIMMED_DIR/${sample}_trimmed_2.fastq"

    if [[ ! -f "$r2" ]]; then
        echo "Missing reverse read for $sample. Skipping."
        continue
    fi

    if [[ -f "$trimmed_r1" && -f "$trimmed_r2" ]]; then
        echo "Skipping $sample: trimmed FASTQ files already exist."
        continue
    fi

    echo "Trimming adapters for $sample..."

    cutadapt \
        -a "$ADAPTER_R1" \
        -A "$ADAPTER_R2" \
        -m "$MIN_LENGTH" \
        -o "$trimmed_r1" \
        -p "$trimmed_r2" \
        "$r1" "$r2"
done

echo "Read trimming completed."
