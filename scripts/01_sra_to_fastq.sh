#!/bin/bash
set -euo pipefail

source config/config.sh

mkdir -p "$FASTQ_DIR"

for sra_file in "$SRA_DIR"/*.sra; do
    sample=$(basename "$sra_file" .sra)

    out1="$FASTQ_DIR/${sample}_1.fastq"
    out2="$FASTQ_DIR/${sample}_2.fastq"

    if [[ -f "$out1" && -f "$out2" ]]; then
        echo "Skipping $sample: FASTQ files already exist."
        continue
    fi

    echo "Converting $sample from SRA to FASTQ..."

    fastq-dump \
        --split-files \
        --outdir "$FASTQ_DIR" \
        "$sra_file"
done

echo "SRA to FASTQ conversion completed."

