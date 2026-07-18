#!/bin/bash
# Map naonopore RNA reads to your gene of interest
cd /pi/wenwen.fang-umw/Shuhao/nanopore/20260710_ROOL3OE_EU1/0710_1/20260710_1644_X3_FBG02251_1d95ae8a/fastq_pass

module load  minimap2/2.28
module load samtools/1.3 
bsub -q short -n 4 -R "rusage[mem=16000]" -M 16000 -W 4:00 \
-o mapping_%J.out -e mapping_%J.err \
minimap2 -ax map-ont -t 4 ROOL3_genomic.fasta UCC118_ROOL3_OE_202607.fastq.gz | \
samtools sort -@ 4 -o ROOL3_genomic.fasta_aligned.sorted.bam -
samtools view -@ 4 -b -F 4 ROOL3_genomic_aligned.sorted.bam > ROOL3_mapped.bam

#local method
# nohup bash -c '
# set -o pipefail
# minimap2 -t 8 -ax splice -uf -k14 \
#     target_region.fasta \
#     ./*.fastq.gz \
#   | samtools sort -@ 8 -o output.bam - \
#   && samtools index -@ 8 output.bam
# ' > run.log 2>&1 &