# nextflow-course-assignment

Partial implementation of an RNA-seq analysis pipeline using Nextflow.

## Pipeline overview

The pipeline performs the following steps:

1. Reference genome indexing
2. Quality control of FASTQ files
3. Read alignment
4. BAM indexing
5. Obtaining counts and pseudocounts
6. MultiQC report generation

## Requirements

- Nextflow
- Conda

## Input files

Place the input files in the `data/` directory:

- Paired-end FASTQ files named `*_R1.fastq.gz` and `*_R2.fastq.gz`
- Reference genome in FASTA format (`reference.fa`)

Expected directory structure:

```text
nextflow-course-assignment/
├── data/
│   ├── sample1_R1.fastq.gz
│   ├── sample1_R2.fastq.gz
│   └── reference.fa
├── processes/
├── main.nf
└── nextflow.config
```

## Optiona to run the pipeline

1. Clone the repository:

```bash
git clone https://github.com/ankashchenko/stepiii_nxf_rnaseq.git
cd stepiii_nxf_rnaseq
nextflow run main.nf -profile conda
```

2. Pull the latest pipeline revision:

```bash
nextflow pull ankashchenko/stepiii_nxf_rnaseq
```

Run the pipeline with Conda:

```bash
nextflow run ankashchenko/stepiii_nxf_rnaseq -profile conda
```

To resume an interrupted or failed run:

```bash
nextflow run ankashchenko/stepiii_nxf_rnaseq -profile conda -resume
```

## Output

Pipeline results are published in the `results/` directory (if configured in the individual processes).

The final MultiQC report provides an overview of the quality control and analysis statistics.