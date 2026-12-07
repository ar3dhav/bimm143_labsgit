# Class 15: Part II: Using AWS Instances
Architha Dhavala (TSN: 200330036)

## Sections 1-8

> **Q1.** What does the star character accomplish in gunzip \*.faa.gz
> command here? Ask Barry, or your class neighbor, if you are not sure!

It’s a wild card which means that the command can pull any file that has
the extension “.faa.gz”

> **Q2.** How many sequences are in this mouse.1.protein.faa file? Hint:
> Try using grep to figure this out…

There are 57055 sequences.

> **Q3.** What happens if you run the above head command without the \>
> mm-first.fa part?

If we run the command then the first 11 lines of mouse.1.protein.faa are
displayed directly in the terminal. They are not saved into a new file.

> **Q4.** What happens if you were to use two ‘\>’ symbols (i.e. \>\>
> mm-first.fa)?

The output is appended to the end of mm-first.fa rather than overwriting
its existing contents.

You can do less mm-first.fa to see the contents of that file (or more
mm-first.fa). You can type space-bar to move down and ‘q’ to get out of
paging mode.

> **Q5.** How would you determine how many sequences are in the
> mm-second.fa file?

We can use grep -c “\>” to count the number of FASTA header lines.

## Section 9: Analyze your results in R

> **Q6.** From reading your results into R how many alignments did we
> generate statistics for in total?

``` r
res <- read.delim("mm-second.x.zebrafish.tsv", header=FALSE)

# Set the colnames
colnames(res) <- c("qseqid", "sseqid", "pident",
                   "length", "mismatch", "gapopen",
                   "qstart", "qend", "sstart",
                   "send", "evalue", "bitscore")

nrow(res)
```

    [1] 52447

From this, the number of alignments is around 52447.

> **Q7.** Using the ggplot2 package make a histogram of the bitscore
> values. What do you notice here? Recall that larger bitscores are
> better. What are the 6 number summary statistics of these bitscore
> values?

``` r
library(ggplot2)

ggplot(res, aes(x = bitscore)) + 
  geom_histogram(bins = 30) + 
  labs(
    title = "distribution of BLAST Bitscores",
    x = "Bitscore",
    y = "Frequency"
  )
```

![](class15_files/figure-commonmark/unnamed-chunk-2-1.png)

From this graph, the higher bitscores are associated with stronger
sequence alignments, and are usually more significant. In this case, the
strongest (or better) sequence alignments have a bitscore around 250 (or
even slightly less).

``` r
summary(res$bitscore)
```

       Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
       26.2   184.0   225.0   223.3   266.0   897.0 

> **Q8.** From a new plot determine if there is a straightforward
> relationship between percent identity (pident) and bitscore (bitscore)
> for the alignments we generated (i.e. a plot of pident vs bitscore)?

``` r
ggplot(res, aes(x = pident, y = bitscore)) +
  geom_point(alpha =0.09) + 
  labs(
    title = "Percent Identity vs Bitscore",
    x = "Percent Identity",
    y = "Bitscore"
  )
```

![](class15_files/figure-commonmark/unnamed-chunk-4-1.png)

From this graph, we can see that there is a relationship between percent
identity and bitscore. However, it is not a straightforward one-to-one
relationship. Although higher percent identity can contribute to a
higher bitscore, bitscores depend on the length of the alignment.
Therefore, two alignments with similar percent idenities can have
different bitscores.

## Sections 1-8

> **Q9.** Finally, generate the following plot with associated trend
> line?

``` r
ggplot(res, aes(x = pident * length, y = bitscore)) +
  geom_point(alpha=0.09) +
  geom_smooth(method = "lm") + 
  labs(
    title = "Bitscore vs. Percent Identity x Alignment Length",
    x = "Percent Identity x Alignment Length",
    y = "Bitscore"
  )
```

    `geom_smooth()` using formula = 'y ~ x'

![](class15_files/figure-commonmark/unnamed-chunk-5-1.png)

> **Q10.** Can you generate a similar plot with -log(evalue) on the
> y-axis? Why do we typically work with -log values in this case? Note
> that an E-value of exactly 0 gives Inf here, so those points will be
> dropped from your plot.

``` r
ggplot(res, aes(x = pident * length, y = -log(evalue))) +
  geom_point(alpha=0.09) +
  geom_smooth(method = "lm") + 
  labs(
    title = "Alignment Score vs. -log(E-value)",
    x = "percent Identity x Alignment Length",
    y = "-log(E-value)"
  )
```

    `geom_smooth()` using formula = 'y ~ x'

    Warning: Removed 284 rows containing non-finite outside the scale range
    (`stat_smooth()`).

![](class15_files/figure-commonmark/unnamed-chunk-6-1.png)
