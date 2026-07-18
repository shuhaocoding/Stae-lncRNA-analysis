import os
os.chdir('/Users/shuhao/Files/UMMS/Research/Paper/Statera/Stae more/Stae blast')

def modify_gtf_for_promoters(input_gtf, output_gtf, promoter_length=1500):
    with open(input_gtf, 'r') as infile, open(output_gtf, 'w') as outfile:
        for line in infile:
            if line.startswith("#"):
                outfile.write(line)
                continue

            columns = line.strip().split("\t")
            if len(columns) != 9:
                continue  # Skip malformed lines
            chrom = columns[0]
            feature = columns[2]
            start = int(columns[3])
            end = int(columns[4])
            strand = columns[6]

            if feature == "transcript":
                # Calculate new start and end for promoter region
                new_end = start
                new_start = max(1, start - promoter_length)
                # Update the columns with new positions
                columns[3] = str(new_start)
                columns[4] = str(new_end)
                columns[2] = "promoter"  # Optionally, change the feature type to promoter
                # Write the modified line to the output file
                outfile.write("\t".join(columns) + "\n")
    print(f"Promoter annotation file created: {output_gtf}")

# Define the input GTF file and output file
input_gtf = "dm6.ensGene.gtf"
output_gtf = "dm6.promoter.gtf"

# Run the function to modify the GTF file
modify_gtf_for_promoters(input_gtf, output_gtf)
