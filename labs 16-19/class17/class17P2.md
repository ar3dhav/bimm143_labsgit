# 17part2
Architha Dhavala (TSN: 200330036)

## Q13

``` r
# Read the data
data <- read.table("rs8067378_ENSG00000172057.6.txt",
                   header = TRUE)

# Sample sizes for each genotype
table(data$geno)
```

    A/A A/G G/G 
    108 233 121 

``` r
# Median expression for each genotype
tapply(data$exp, data$geno, median)
```

         A/A      A/G      G/G 
    31.24847 25.06486 20.07363 

> There are 108 samples with the A/A genotype, 233 with A/G, and 121
> with G/G. The median expression levels are 31.25 for A/A, 25.06 for
> A/G, and 20.07 for G/G.

# Q14.

``` r
boxplot(exp ~ geno,
        data = data,
        col = c("purple", "green", "yellow"),
        xlab = "rs8067378 genotype",
        ylab = "ORMDL3 expression",
        main = "ORMDL3 expression by genotype")
```

![](class17P2_files/figure-commonmark/unnamed-chunk-2-1.png)

> From the boxplot, the A/A group has the highest ORMDL3 expression, and
> the G/G group has the lowest. The A/G group is in between. This
> suggests that having more copies of the G allele is associated with
> lower ORMDL3 expression, although the plot alone cannot show that the
> SNP causes this change.
