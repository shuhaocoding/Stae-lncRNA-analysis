import os
def concatenate_gff3(input_directory, output_file):
    with open(output_file, 'w') as outfile:
        outfile.write("##gff-version 3\n")  # Write the GFF3 version header

        for filename in os.listdir(input_directory):
            if filename.endswith(".gff3"):
                filepath = os.path.join(input_directory, filename)
                with open(filepath, 'r') as infile:
                    # Skip the first line (version header) of each file
                    next(infile)
                    for line in infile:
                        outfile.write(line)
    print(f"Concatenation complete")

# Define the directory containing the GFF3 files and the output file
input_directory = '/Users/shuhao/Desktop/TE anno'
output_file = "TEconcatenated.gff3"

# Run the concatenation function
concatenate_gff3(input_directory, output_file)
