# RSeQC Docker Image
# RNA-seq Quality Control package
# https://rseqc.sourceforge.net/

FROM python:3.11-slim

LABEL maintainer="Samuel Ahuno <ekwame001@gmail.com>"
LABEL description="RSeQC - RNA-seq Quality Control package with comprehensive evaluation tools for high throughput sequence data"
LABEL version="5.0.4"

# Install system dependencies
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    build-essential \
    zlib1g-dev \
    libbz2-dev \
    liblzma-dev \
    libcurl4-openssl-dev \
    && rm -rf /var/lib/apt/lists/*

# Install RSeQC and its dependencies
RUN pip3 install --no-cache-dir \
    RSeQC==5.0.4 \
    bx-python \
    pysam \
    pyBigWig \
    HTSeq

# Set working directory
WORKDIR /data

# Add entrypoint to display help when no command is provided
ENTRYPOINT ["/bin/bash"]
CMD ["-c", "echo 'RSeQC v5.0.4 Docker Container' && echo 'Available tools: bam2fq.py, bam2wig.py, bam_stat.py, clipping_profile.py, deletion_profile.py, divide_bam.py, FPKM_count.py, geneBody_coverage.py, infer_experiment.py, inner_distance.py, insertion_profile.py, junction_annotation.py, junction_saturation.py, mismatch_profile.py, normalize_bigwig.py, overlay_bigwig.py, read_distribution.py, read_duplication.py, read_GC.py, read_hexamer.py, read_NVC.py, read_quality.py, RNA_fragment_size.py, rpkm_saturation.py, spilt_bam.py, split_paired_bam.py, tin.py' && /bin/bash"]
