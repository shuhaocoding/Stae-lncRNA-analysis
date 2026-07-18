"""
 This script reads a FASTA file with sequences spanning multiple lines,
 merges these into single sequence lines for each entry, and writes the
 result to a new FASTA file.
 """
import os
os.chdir('/Users/shuhao/Desktop')

def format_fasta(input_file, output_file):
    with open(input_file, 'r') as infile, open(output_file, 'w') as outfile:
        sequence_lines = []
        header = None
        for line in infile:
            line = line.strip()
            if line.startswith('>'):  # Check if the line is a header
                if header:
                    # Write the previous header and sequence
                    outfile.write(header + '\n')
                    outfile.write(''.join(sequence_lines) + '\n')
                header = line  # Update the header
                sequence_lines = []  # Reset the sequence list
            else:
                sequence_lines.append(line)
        # Don't forget to write the last header and sequence
        if header:
            outfile.write(header + '\n')
            outfile.write(''.join(sequence_lines) + '\n')

# Example usage
format_fasta('dm6.fa', 'formatted_dm6.fa')
