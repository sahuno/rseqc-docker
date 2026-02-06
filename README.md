# RSeQC Docker Image

[![Build and Push Docker Image](https://github.com/sahuno/rseqc-docker/actions/workflows/docker-build.yml/badge.svg)](https://github.com/sahuno/rseqc-docker/actions/workflows/docker-build.yml)
[![Docker Image Version](https://img.shields.io/docker/v/sahuno/rseqc?sort=semver)](https://hub.docker.com/r/sahuno/rseqc)
[![Docker Image Size](https://img.shields.io/docker/image-size/sahuno/rseqc)](https://hub.docker.com/r/sahuno/rseqc)
[![Docker Pulls](https://img.shields.io/docker/pulls/sahuno/rseqc)](https://hub.docker.com/r/sahuno/rseqc)

Docker container for [RSeQC](https://rseqc.sourceforge.net/) - a comprehensive RNA-seq quality control package.

## About RSeQC

RSeQC provides a number of useful modules that can comprehensively evaluate high throughput sequence data, especially RNA-seq data. It includes tools for:

- RNA-seq quality control
- Sequence quality inspection
- Bias detection (PCR, GC, nucleotide composition)
- Saturation evaluation
- Coverage uniformity assessment
- Strand specificity determination
- Transcript integrity measurement

## Quick Start

### Pull the image

```bash
docker pull sahuno/rseqc:latest
```

### Run a container

```bash
docker run -it --rm -v $(pwd):/data sahuno/rseqc:latest
```

### Run RSeQC tools

```bash
# Example: Check bam statistics
docker run --rm -v $(pwd):/data sahuno/rseqc:latest \
  bam_stat.py -i /data/sample.bam

# Example: Infer experiment (strand specificity)
docker run --rm -v $(pwd):/data sahuno/rseqc:latest \
  infer_experiment.py -r /data/reference.bed -i /data/sample.bam

# Example: Gene body coverage
docker run --rm -v $(pwd):/data sahuno/rseqc:latest \
  geneBody_coverage.py -r /data/reference.bed -i /data/sample.bam -o /data/output
```

## Available Tools

RSeQC v5.0.4 includes the following tools:

- `bam2fq.py` - Convert BAM to FASTQ
- `bam2wig.py` - Convert BAM to wiggle/bigWig
- `bam_stat.py` - Summarize BAM mapping statistics
- `clipping_profile.py` - Estimate clipping profile
- `deletion_profile.py` - Calculate deletion profile
- `divide_bam.py` - Divide BAM file by strandness
- `FPKM_count.py` - Calculate FPKM values
- `geneBody_coverage.py` - Read coverage over gene body
- `infer_experiment.py` - Infer RNA-seq experiment design
- `inner_distance.py` - Calculate inner distance between read pairs
- `insertion_profile.py` - Calculate insertion profile
- `junction_annotation.py` - Annotate splice junctions
- `junction_saturation.py` - Check splice junction saturation
- `mismatch_profile.py` - Calculate mismatch profile
- `normalize_bigwig.py` - Normalize bigWig files
- `overlay_bigwig.py` - Overlay multiple bigWig files
- `read_distribution.py` - Calculate read distribution over genome features
- `read_duplication.py` - Estimate read duplication rate
- `read_GC.py` - Calculate GC content
- `read_hexamer.py` - Calculate hexamer frequency
- `read_NVC.py` - Generate nucleotide versus cycle plot
- `read_quality.py` - Assess read quality
- `RNA_fragment_size.py` - Calculate RNA fragment size
- `rpkm_saturation.py` - Check RPKM saturation
- `split_bam.py` - Split BAM file
- `split_paired_bam.py` - Split paired-end BAM
- `tin.py` - Calculate transcript integrity number

## Usage with Singularity (for HPC)

```bash
# Pull Docker image to Singularity
singularity pull docker://sahuno/rseqc:latest

# Run with Singularity
singularity exec --bind /data1/greenbab rseqc_latest.sif bam_stat.py -i sample.bam
```

## Building the Image Locally

```bash
git clone https://github.com/sahuno/rseqc-docker.git
cd rseqc-docker
docker build -t sahuno/rseqc:latest .
```

## Image Details

- **Base Image**: Python 3.11-slim
- **RSeQC Version**: 5.0.4
- **Python Version**: 3.11
- **Dependencies**: bx-python, pysam, pyBigWig, HTSeq

## Documentation

For detailed documentation on each tool, visit the [RSeQC website](https://rseqc.sourceforge.net/).

## License

RSeQC is distributed under the GNU GPL v2 license.

## Maintainer

Samuel Ahuno (ekwame001@gmail.com)

## Links

- [RSeQC Official Website](https://rseqc.sourceforge.net/)
- [Docker Hub Repository](https://hub.docker.com/r/sahuno/rseqc)
- [GitHub Repository](https://github.com/sahuno/rseqc-docker)
