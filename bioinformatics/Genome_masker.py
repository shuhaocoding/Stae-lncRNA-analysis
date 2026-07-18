'''
This script is to generate a masked genome from the original genome
'''
import os
os.chdir('/Users/shuhao/Desktop')

def mask_sequence(infile, outfile, chr_name, start, end):
    write = False
    with open(infile, 'r') as fi, open(outfile, 'w') as fo:
        for line in fi:
            if line.startswith('>'):
                if line == '>' + chr_name + '\n':
                    write = True
                    fo.write(line)
                else:
                    if write:
                        write = False
                    fo.write(line)
            elif write:
                line_before = line[:start-1]
                line_masked = 'N' * (end - start + 1)
                line_after = line[end:]
                fo.write(line_before + line_masked + line_after)
                print(line[start-1:end])
            else:
                fo.write(line)
                
# Usage
mask_sequence('formatted_dm6.fa', 'dm6_masked.fa', 'chrX', 3545750, 3546110)
