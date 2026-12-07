# HW6Functions
Architha Dhavala (BIMM 143)

## Q1. What type of object does read.pdb() return?

It returns a list with the class “pdb”. This stores information about
the protein, including its atoms, coordinates, and B-factors.

## Q2. What does trim.pdb() do?

It keeps only the part of the protein structure we want to analyze.
Here, it selects the alpha-carbon atoms from chain A.

## Q3. How do you remove the black and gray rectangles? What do they represent?

We can remove them by setting sse = NULL. The black rectangles show
alpha helices, and the gray rectangles show beta strands in the protein.

## Q4. What would be a better plot for comparing the proteins?

I would put all three lines on the same plot and use a different color
for each protein. This would make it easier to compare their peaks and
see where their B-factor patterns are similar.

## Q5. Which proteins have the most similar B-factor trends? How could you measure this?

We can compare the proteins by calculating the distances between their
B-factor values and making a dendrogram. The two proteins that group
together first have the most similar profiles. rbind() combines the
values, dist() calculates the distances, and hclust() groups the
proteins based on those distances.

## Q6. How would you make the code work for different proteins?

I made a function that takes a PDB ID and a chain name as inputs. It
reads the structure, selects the alpha-carbon atoms, and plots their
B-factors. It also returns the B-factor values so I can use them for
comparisons later. This saves me from copying and changing the same code
each time.

For my additional example, I chose p53 because it is a tumor suppressor
related to cancer. I used the PDB ID “1TUP” to show that my function
works with another protein. Its plot shows how the B-factors vary across
the observed residues in chain A.

``` r
# Run this line once if you do not have bio3d installed:
# install.packages("bio3d")

library(bio3d)

# This function plots B-factors for a protein.
# Inputs: a PDB ID and a chain name (default is chain A).
# Output: a plot and the B-factor values for that chain.

protein_bfactor <- function(pdb_id, chain = "A") {

# Read the protein structure.
  protein <- read.pdb(pdb_id)

# Keep only alpha-carbon atoms from the selected chain.
  selected_chain <- trim.pdb(
    protein,
    chain = chain,
    elety = "CA"
  )

# Make sure the selected chain contains alpha-carbon atoms.
  if (nrow(selected_chain$atom) == 0) {
    stop("No alpha-carbon atoms found. Check the chain name.")
  }

# Get the B-factor values.
  b_factors <- selected_chain$atom$b

# Plot the values with secondary structure annotations.
  plotb3(
    b_factors,
    resno = selected_chain$atom$resno,
    sse = selected_chain,
    type = "l",
    xlab = "Residue number",
    ylab = "B-factor",
    main = paste(pdb_id, "- Chain", chain)
  )

# Return the values so we can compare proteins later.
  return(b_factors)
}

# Use the function on the three assigned structures.
s1.b <- protein_bfactor("4AKE")
```

      Note: Accessing on-line PDB file

![](HW6Functions_files/figure-commonmark/unnamed-chunk-1-1.png)

``` r
s2.b <- protein_bfactor("1AKE")
```

      Note: Accessing on-line PDB file
       PDB has ALT records, taking A only, rm.alt=TRUE

![](HW6Functions_files/figure-commonmark/unnamed-chunk-1-2.png)

``` r
s3.b <- protein_bfactor("1E4Y")
```

      Note: Accessing on-line PDB file

![](HW6Functions_files/figure-commonmark/unnamed-chunk-1-3.png)

``` r
# Cancer-related example: p53 bound to DNA.
p53.b <- protein_bfactor("1TUP")
```

      Note: Accessing on-line PDB file

![](HW6Functions_files/figure-commonmark/unnamed-chunk-1-4.png)
