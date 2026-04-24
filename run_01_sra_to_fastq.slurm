#!/bin/bash
#SBATCH --job-name=sra_to_fastq
#SBATCH --mem=16G
#SBATCH --partition=long
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --time=1-00:00:00
#SBATCH --output=logs/sra_to_fastq_%j.out
#SBATCH --error=logs/sra_to_fastq_%j.err
#SBATCH --mail-user=sudeepthi@insti.edu
#SBATCH --mail-type=FAIL

module add SRA-Toolkit/3.0.0-centos_linux64

bash scripts/01_sra_to_fastq.sh

