#!/bin/bash
#SBATCH --job-name=cutadapt_trim
#SBATCH --mem=16G
#SBATCH --partition=long
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --time=1-00:00:00
#SBATCH --output=logs/cutadapt_%j.out
#SBATCH --error=logs/cutadapt_%j.err
#SBATCH --mail-user=your_email@example.com
#SBATCH --mail-type=FAIL

module load cutadapt

bash scripts/02_trim_cutadapt.sh


