'''
This script is to identify genes corresponding to the subject sequences from BLAST
'''
import os
import pandas as pd
import pybedtools
from pybedtools import BedTool
os.chdir('/Users/shuhao/Files/UMMS/Research/Paper/Statera/Stae more/Stae blast')

# Load BLAST results (formatted txt file from BLAST)
blast_results = pd.read_csv('results2.txt', delimiter='\t', header=None, names=['sseqid', 'sstart', 'send', 'strand', 'evalue'])
# Map 'minus' to '-' and 'plus' to '+'
strand_mapping = {
    'minus': '-',
    'plus': '+'
}
blast_results['strand'] = blast_results['strand'].replace(strand_mapping)
blast_results[['sstart', 'send']] = blast_results.apply(lambda row: pd.Series([min(row['sstart'], row['send']), max(row['sstart'], row['send'])]), axis=1)
blast_bed = BedTool.from_dataframe(blast_results[['sseqid', 'sstart', 'send', 'strand', 'evalue']])

# Load GTF annotations
annotations = BedTool('dm6.promoter.gtf')
simplified_anno = annotations.cut([0, 3, 4, 6, 8])

# Intersect BLAST hits with annotations
intersected = blast_bed.intersect(simplified_anno, wa=True, wb=True)

df = intersected.to_dataframe(header=None, names=['qchr', 'qstart', 'qend', 'qstrand', 'evalue', 'schr', 'sstart', 'send', 'sstrand', 'annotations'])
# Extract the gene_id from the last column
df['gene_id'] = df['annotations'].str.extract(r'gene_id "([^;]+)"')
df.to_csv('results_with_promoters.txt', sep='\t', index=False, header=True)

