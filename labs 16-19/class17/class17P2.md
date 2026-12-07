<div id="quarto-document-content" class="content" role="main">

<div id="title-block-header" class="header quarto-title-block default">

<div class="quarto-title">

# 17part2

</div>

<div class="quarto-title-meta">

<div>

<div class="quarto-title-meta-heading">

Author

</div>

<div class="quarto-title-meta-contents">

Architha Dhavala (TSN: 200330036)

</div>

</div>

</div>

</div>

<div id="q13" class="section level2">

## Q13

<div class="cell">

<div class="code-copy-outer-scaffold">

``` r
# Read the data
data <- read.table("rs8067378_ENSG00000172057.6.txt",
                   header = TRUE)

# Sample sizes for each genotype
table(data$geno)
```

</div>

<div class="cell-output cell-output-stdout">

    A/A A/G G/G 
    108 233 121 

</div>

<div class="code-copy-outer-scaffold">

``` r
# Median expression for each genotype
tapply(data$exp, data$geno, median)
```

</div>

<div class="cell-output cell-output-stdout">

         A/A      A/G      G/G 
    31.24847 25.06486 20.07363 

</div>

</div>

> There are 108 samples with the A/A genotype, 233 with A/G, and 121
> with G/G. The median expression levels are 31.25 for A/A, 25.06 for
> A/G, and 20.07 for G/G.

</div>

<div id="q14." class="section level1">

# Q14.

<div class="cell">

<div class="code-copy-outer-scaffold">

``` r
boxplot(exp ~ geno,
        data = data,
        col = c("purple", "green", "yellow"),
        xlab = "rs8067378 genotype",
        ylab = "ORMDL3 expression",
        main = "ORMDL3 expression by genotype")
```

</div>

<div class="cell-output-display">

<div>

<figure class="figure">
<p><img
src="class17P2_media/class17P2_files/figure-html/unnamed-chunk-2-1.png"
class="img-fluid figure-img" width="672" /></p>
</figure>

</div>

</div>

</div>

> From the boxplot, the A/A group has the highest ORMDL3 expression, and
> the G/G group has the lowest. The A/G group is in between. This
> suggests that having more copies of the G allele is associated with
> lower ORMDL3 expression, although the plot alone cannot show that the
> SNP causes this change.

</div>

</div>
