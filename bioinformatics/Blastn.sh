#!/bin/bash
# Local blastn for finding homologous regions in the genome for a gene of interest
cd ~/Desktop/'for blast'

blastn -task blastn -query stae.fa -db dm6_masked_db \
-evalue 50 -word_size 7 \
-reward 1 -penalty -1 -gapopen 2 -gapextend 1 \
-qcov_hsp_perc 4 \
-soft_masking false \
-outfmt "6 sseqid sstart send sstrand evalue" \
-out results2.txt

<< 'ver1'
blastn -task blastn -query stae.fa -db dm6_masked_db \
-evalue 50 -word_size 7 \
-reward 1 -penalty -1 -gapopen 2 -gapextend 1 \
-qcov_hsp_perc 4 \
-soft_masking false \
-out results.txt
ver1

<< 'ver2'
blastn -task blastn -query stae.fa -db dm6_masked_db \
-evalue 50 -word_size 7 \
-reward 1 -penalty -1 -gapopen 2 -gapextend 1 \
-qcov_hsp_perc 4 \
-soft_masking false \
-outfmt "6 sseqid sstart send sstrand evalue" \
-out results2.txt
ver2

