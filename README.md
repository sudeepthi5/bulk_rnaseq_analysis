# Bulk RNA-seq HISAT2 HPC Workflow

This repository contains a modular bulk RNA-seq preprocessing and alignment workflow designed for HPC environments using Slurm. Change Slurm/HPC job parameters based on the sample size and number. Change tool parameters based on single/paired library, genome(based on species and versions). 

## Workflow

1. Convert SRA files to paired-end FASTQ files using SRA Toolkit
2. Trim adapter sequences using Cutadapt
3. Align trimmed reads to the human genome using HISAT2

## Features

- Modular scripts for each analysis step
- Slurm job scripts for HPC execution
- Configurable input/output directories
- Skip logic to avoid repeating completed steps
- Organized logs and output folders

## Tools

- SRA Toolkit
- Cutadapt
- HISAT2
- Bash
- Slurm

## Usage

Edit the configuration file:

```bash
config/config.sh

