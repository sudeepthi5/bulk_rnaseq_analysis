#!/bin/bash
#SBATCH --job-name=hisat2_align
#SBATCH --mem=32G
#SBATCH --partition=long
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --time=3-00:00:00
#SBATCH --output=logs/hisat2_%j.out
#SBATCH --error=logs/hisat2_%j.err
#SBATCH --mail-user=your_email@example.com
#SBATCH --mail-type=FAIL

module load HISAT2/2.1.0-foss-2016b

bash scripts/03_align_hisat2.sh

