os.chdir('/Users/shuhao/Files/UMMS/Research/Paper/Statera/Stae more/Stae blast')

def add_chr_prefix_to_chromosomes(input_gff3, output_gff3):
    with open(input_gff3, 'r') as infile, open(output_gff3, 'w') as outfile:
        for line in infile:
            if line.startswith('#'):
                outfile.write(line)
                continue
            columns = line.strip().split('\t')
            if len(columns) > 0:
                columns[0] = 'chr' + columns[0]
                # Join the columns back into a line
                modified_line = '\t'.join(columns)
                outfile.write(modified_line + '\n')

# Define the input and output GFF3 file paths
input_gff3 = "TEconcatenated.gff3"
output_gff3 = "TEconcatenated_sd.gff3"

# Modify the chromosome identifiers
add_chr_prefix_to_chromosomes(input_gff3, output_gff3)
