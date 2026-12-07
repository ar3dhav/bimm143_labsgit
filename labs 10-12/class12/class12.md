# class12
Architha Dhavala (TSS:200330036)

## Background

Today we will do our first RNASeq analysis of a dataset from a study of
a common synthetic glucorticoid, called dexamethasone, on airway muscle
cells.

## Data Import

There are two input CSV files to read, the first is so-called “counts”
data and the second is metadata about the design of the experiment
(i.e. the columns in “counts”)

``` r
counts <- read.csv("airway_scaledcounts.csv", row.names= 1)
metadata <- read.csv("airway_metadata.csv")
```

``` r
head(counts)
```

                    SRR1039508 SRR1039509 SRR1039512 SRR1039513 SRR1039516
    ENSG00000000003        723        486        904        445       1170
    ENSG00000000005          0          0          0          0          0
    ENSG00000000419        467        523        616        371        582
    ENSG00000000457        347        258        364        237        318
    ENSG00000000460         96         81         73         66        118
    ENSG00000000938          0          0          1          0          2
                    SRR1039517 SRR1039520 SRR1039521
    ENSG00000000003       1097        806        604
    ENSG00000000005          0          0          0
    ENSG00000000419        781        417        509
    ENSG00000000457        447        330        324
    ENSG00000000460         94        102         74
    ENSG00000000938          0          0          0

``` r
head(metadata)
```

              id     dex celltype     geo_id
    1 SRR1039508 control   N61311 GSM1275862
    2 SRR1039509 treated   N61311 GSM1275863
    3 SRR1039512 control  N052611 GSM1275866
    4 SRR1039513 treated  N052611 GSM1275867
    5 SRR1039516 control  N080611 GSM1275870
    6 SRR1039517 treated  N080611 GSM1275871

> **Q1.** How many genes are in this dataset?

``` r
nrow(counts)
```

    [1] 38694

> **Q2.** How many ‘control’ cell lines do we have?

``` r
sum(metadata$dex == "control")
```

    [1] 4

## Analysis

``` r
head(counts)
```

                    SRR1039508 SRR1039509 SRR1039512 SRR1039513 SRR1039516
    ENSG00000000003        723        486        904        445       1170
    ENSG00000000005          0          0          0          0          0
    ENSG00000000419        467        523        616        371        582
    ENSG00000000457        347        258        364        237        318
    ENSG00000000460         96         81         73         66        118
    ENSG00000000938          0          0          1          0          2
                    SRR1039517 SRR1039520 SRR1039521
    ENSG00000000003       1097        806        604
    ENSG00000000005          0          0          0
    ENSG00000000419        781        417        509
    ENSG00000000457        447        330        324
    ENSG00000000460         94        102         74
    ENSG00000000938          0          0          0

## Our Plan

We want to compare “control” vs “treated” (i.e. no drug vs drug
experiments). We can calculate the mean count value for every gene
(rows) in all 4 “control” experiments and compare it to the mean “count”
value in all “treated” experiments(columns).

2.  Extract all “control” columns

``` r
control.inds <- metadata$dex == "control"
control.counts <- counts[, control.inds]
dim(control.counts)
```

    [1] 38694     4

2.  Calculate the mean for each row (gene) of these columns

``` r
control.mean <- rowMeans(control.counts)
```

> **Q3.** How could you make the code for calculating the mean more
> robust?

`rowMeans()` calculates the mean of the amount of control samples there
are. This makes the code work even if the number of control samples
changes without just having a fixed number.

> **Q4.** Calculate the mean for each gene across the treated samples
> and store it in `treated.mean`.

``` r
treated.inds <- metadata$dex == "treated"
treated.counts <- counts[, treated.inds]
treated.mean <- rowMeans(treated.counts)
```

For easy book-keeping lets store these two mean values together in one
`data.frame` called `meancounts`

``` r
meancounts <- data.frame(control.mean, treated.mean)
```

> **Q5(a).** Make a scatter plot of the treated means against the
> control means using base R.

``` r
plot(meancounts$control.mean, meancounts$treated.mean,
     xlab = "Mean control count",
     ylab = "Mean treated count")
```

![](class12_files/figure-commonmark/unnamed-chunk-11-1.png)

> **Q5(b).** What `geom_` function would you use to make the same plot
> in ggplot2?

I would use `geom_point()`.

``` r
library(ggplot2)
ggplot(meancounts, aes(control.mean, treated.mean)) +
  geom_point(alpha = 0.2)
```

![](class12_files/figure-commonmark/unnamed-chunk-12-1.png)

> **Q6.** Re-plot both axes on a log scale. What argument does `plot()`
> use?

The base R argument is `log = "xy"`. For the ggplot below, I used
`scale_x_log10()` and `scale_y_log10()`. I included genes with positive
means in both groups because zero cannot be plotted on a log scale.

``` r
positive.means <- meancounts$control.mean > 0 & meancounts$treated.mean > 0

ggplot(meancounts[positive.means, ], aes(control.mean, treated.mean)) +
  geom_point(alpha = 0.2) +
  scale_x_log10() +
  scale_y_log10()
```

![](class12_files/figure-commonmark/unnamed-chunk-13-1.png)

We can compare the mean values of treated and control in terms of “log
fold change values”. Typically we use log2 units of “treated/control.”

``` r
log2(20/40)
```

    [1] -1

The negative value means that the drug caused the gene expression to go
**down** (down regulation).

``` r
log2(20/20)
```

    [1] 0

``` r
meancounts$log2fc <- log2(meancounts$treated.mean/meancounts$control.mean)
```

``` r
head(meancounts)
```

                    control.mean treated.mean      log2fc
    ENSG00000000003       900.75       658.00 -0.45303916
    ENSG00000000005         0.00         0.00         NaN
    ENSG00000000419       520.50       546.00  0.06900279
    ENSG00000000457       339.75       316.50 -0.10226805
    ENSG00000000460        97.25        78.75 -0.30441833
    ENSG00000000938         0.75         0.00        -Inf

``` r
zero.vals <- which(meancounts[,1:2]==0, arr.ind=TRUE)

to.rm <- unique(zero.vals[,1])
mycounts <- meancounts[-to.rm,]
head(mycounts)
```

                    control.mean treated.mean      log2fc
    ENSG00000000003       900.75       658.00 -0.45303916
    ENSG00000000419       520.50       546.00  0.06900279
    ENSG00000000457       339.75       316.50 -0.10226805
    ENSG00000000460        97.25        78.75 -0.30441833
    ENSG00000000971      5219.00      6687.50  0.35769358
    ENSG00000001036      2327.00      1785.75 -0.38194109

> **Q7.** What does `arr.ind = TRUE` do, and why do we use the first
> column and `unique()`?

`arr.ind = TRUE` makes `which()` return the row and column of each zero.
The first column gives the row numbers which then indentifies the genes.
If a gene has a zero mean in both groups, its row number appears twice.
`unique()` gives us each row number once before we remove those rows.

> **Q8.** How many genes have a log2 fold change greater than 2?

``` r
up.ind <- mycounts$log2fc > 2
sum(up.ind)
```

    [1] 250

There are **250 genes** with a log2 fold change greater than 2.

> **Q9.** How many genes have a log2 fold change below -2?

``` r
down.ind <- mycounts$log2fc < -2
sum(down.ind)
```

    [1] 367

There are **367 genes** with a log2 fold change below -2.

> **Q10.** Do you trust these results? Why or why not?

I would use the results to get an idea. We compared raw group means so
differences in sequencing depth can affect the fold changes and genes
with low counts can have large fold changes from small differences in
counts. The calculation disregards how much the counts vary across
replicates. DESeq2 accounts for sequencing depth and variability across
samples and gives adjusted p-values for testing many genes.

## DeSeq2 Analysis

Let’s do this properly and put a P-value on these differences to keep
our inner stats nerd happy!

``` r
library(DESeq2)
```

To use DESeq2 we need to have our input data (our `counts` and
`metadata`) stored together in a specific format that DESeq uses.

``` r
# Set up for DESeq
dds <- DESeqDataSetFromMatrix(countData = counts,
                              colData = metadata,
                              design = ~dex)
```

    converting counts to integer mode

    Warning in DESeqDataSet(se, design = design, ignoreRank): some variables in
    design formula are characters, converting to factors

Now we can run the main analysis with the `DESeq()` function

``` r
dds <- DESeq(dds)
```

    estimating size factors

    estimating dispersions

    gene-wise dispersion estimates

    mean-dispersion relationship

    final dispersion estimates

    fitting model and testing

We can get our main results table from this `dds` object with the
`results` function:

``` r
res <- results(dds)
head(res)
```

    log2 fold change (MLE): dex treated vs control 
    Wald test p-value: dex treated vs control 
    DataFrame with 6 rows and 6 columns
                      baseMean log2FoldChange     lfcSE      stat    pvalue
                     <numeric>      <numeric> <numeric> <numeric> <numeric>
    ENSG00000000003 747.194195      -0.350703  0.168242 -2.084514 0.0371134
    ENSG00000000005   0.000000             NA        NA        NA        NA
    ENSG00000000419 520.134160       0.206107  0.101042  2.039828 0.0413675
    ENSG00000000457 322.664844       0.024527  0.145134  0.168996 0.8658000
    ENSG00000000460  87.682625      -0.147143  0.256995 -0.572550 0.5669497
    ENSG00000000938   0.319167      -1.732289  3.493601 -0.495846 0.6200029
                         padj
                    <numeric>
    ENSG00000000003  0.163017
    ENSG00000000005        NA
    ENSG00000000419  0.175937
    ENSG00000000457  0.961682
    ENSG00000000460  0.815805
    ENSG00000000938        NA

## Summary figure

``` r
ggplot(as.data.frame(res)) + 
  aes(log2FoldChange, padj) +
  geom_point()
```

    Warning: Removed 23549 rows containing missing values or values outside the scale range
    (`geom_point()`).

![](class12_files/figure-commonmark/unnamed-chunk-25-1.png)

``` r
ggplot(as.data.frame(res)) + 
  aes(log2FoldChange, -log(padj)) +
  geom_point() +
  geom_vline(xintercept = -2, color = "red") +
  geom_vline(xintercept = +2, color = "red") + 
  geom_hline(yintercept = -log(0.005), color = "red") +
  labs(title = "Plotting Fold Change vs. adj. p-value")
```

    Warning: Removed 23549 rows containing missing values or values outside the scale range
    (`geom_point()`).

![](class12_files/figure-commonmark/unnamed-chunk-26-1.png)

## Save our results

``` r
write.csv(res, file = "deseq_results.csv")
```

## Continued

## Save our results so far

``` r
write.csv(res, file="my_results.csv")
```

## Adding Annotation

Our main results to date are in the object called `res`. It has only
Ensembl IDs at the moment.

``` r
head(res)
```

    log2 fold change (MLE): dex treated vs control 
    Wald test p-value: dex treated vs control 
    DataFrame with 6 rows and 6 columns
                      baseMean log2FoldChange     lfcSE      stat    pvalue
                     <numeric>      <numeric> <numeric> <numeric> <numeric>
    ENSG00000000003 747.194195      -0.350703  0.168242 -2.084514 0.0371134
    ENSG00000000005   0.000000             NA        NA        NA        NA
    ENSG00000000419 520.134160       0.206107  0.101042  2.039828 0.0413675
    ENSG00000000457 322.664844       0.024527  0.145134  0.168996 0.8658000
    ENSG00000000460  87.682625      -0.147143  0.256995 -0.572550 0.5669497
    ENSG00000000938   0.319167      -1.732289  3.493601 -0.495846 0.6200029
                         padj
                    <numeric>
    ENSG00000000003  0.163017
    ENSG00000000005        NA
    ENSG00000000419  0.175937
    ENSG00000000457  0.961682
    ENSG00000000460  0.815805
    ENSG00000000938        NA

We will use two Bioconductor packages to add gene annotations to our
results. These are **AnnotationDbi** and **org.Hs.eg.db**.

``` r
library(AnnotationDbi)
library(org.Hs.eg.db)
```

Let’s first have a look at the different database formats we can map
between:

``` r
columns(org.Hs.eg.db)
```

     [1] "ACCNUM"       "ALIAS"        "ENSEMBL"      "ENSEMBLPROT"  "ENSEMBLTRANS"
     [6] "ENTREZID"     "ENZYME"       "EVIDENCE"     "EVIDENCEALL"  "GENENAME"    
    [11] "GENETYPE"     "GO"           "GOALL"        "IPI"          "MAP"         
    [16] "OMIM"         "ONTOLOGY"     "ONTOLOGYALL"  "PATH"         "PFAM"        
    [21] "PMID"         "PROSITE"      "REFSEQ"       "SYMBOL"       "UCSCKG"      
    [26] "UNIPROT"     

We can use the `mapIds()` function to map our `ENSEMBL` row names to
gene symbols.

``` r
res$symbol <- mapIds(
  org.Hs.eg.db,
  keys = rownames(res),
  keytype = "ENSEMBL",
  column = "SYMBOL"
)
```

    'select()' returned 1:many mapping between keys and columns

``` r
head(res)
```

    log2 fold change (MLE): dex treated vs control 
    Wald test p-value: dex treated vs control 
    DataFrame with 6 rows and 7 columns
                      baseMean log2FoldChange     lfcSE      stat    pvalue
                     <numeric>      <numeric> <numeric> <numeric> <numeric>
    ENSG00000000003 747.194195      -0.350703  0.168242 -2.084514 0.0371134
    ENSG00000000005   0.000000             NA        NA        NA        NA
    ENSG00000000419 520.134160       0.206107  0.101042  2.039828 0.0413675
    ENSG00000000457 322.664844       0.024527  0.145134  0.168996 0.8658000
    ENSG00000000460  87.682625      -0.147143  0.256995 -0.572550 0.5669497
    ENSG00000000938   0.319167      -1.732289  3.493601 -0.495846 0.6200029
                         padj      symbol
                    <numeric> <character>
    ENSG00000000003  0.163017      TSPAN6
    ENSG00000000005        NA        TNMD
    ENSG00000000419  0.175937        DPM1
    ENSG00000000457  0.961682       SCYL3
    ENSG00000000460  0.815805       FIRRM
    ENSG00000000938        NA         FGR

> **Q11.** Add the Entrez ID, UniProt accession, and gene name as
> columns in `res`.

``` r
res$entrez <- mapIds(
  org.Hs.eg.db,
  keys = rownames(res),
  keytype = "ENSEMBL",
  column = "ENTREZID"
)
```

    'select()' returned 1:many mapping between keys and columns

``` r
res$uniprot <- mapIds(
  org.Hs.eg.db,
  keys = rownames(res),
  keytype = "ENSEMBL",
  column = "UNIPROT"
)
```

    'select()' returned 1:many mapping between keys and columns

``` r
res$genename <- mapIds(
  org.Hs.eg.db,
  keys = rownames(res),
  keytype = "ENSEMBL",
  column = "GENENAME"
)
```

    'select()' returned 1:many mapping between keys and columns

``` r
head(res)
```

    log2 fold change (MLE): dex treated vs control 
    Wald test p-value: dex treated vs control 
    DataFrame with 6 rows and 10 columns
                      baseMean log2FoldChange     lfcSE      stat    pvalue
                     <numeric>      <numeric> <numeric> <numeric> <numeric>
    ENSG00000000003 747.194195      -0.350703  0.168242 -2.084514 0.0371134
    ENSG00000000005   0.000000             NA        NA        NA        NA
    ENSG00000000419 520.134160       0.206107  0.101042  2.039828 0.0413675
    ENSG00000000457 322.664844       0.024527  0.145134  0.168996 0.8658000
    ENSG00000000460  87.682625      -0.147143  0.256995 -0.572550 0.5669497
    ENSG00000000938   0.319167      -1.732289  3.493601 -0.495846 0.6200029
                         padj      symbol      entrez     uniprot
                    <numeric> <character> <character> <character>
    ENSG00000000003  0.163017      TSPAN6        7105  A0A087WYV6
    ENSG00000000005        NA        TNMD       64102      Q9H2S6
    ENSG00000000419  0.175937        DPM1        8813      H0Y368
    ENSG00000000457  0.961682       SCYL3       57147      X6RHX1
    ENSG00000000460  0.815805       FIRRM       55732      A6NFP1
    ENSG00000000938        NA         FGR        2268      B7Z6W7
                                  genename
                               <character>
    ENSG00000000003          tetraspanin 6
    ENSG00000000005            tenomodulin
    ENSG00000000419 dolichyl-phosphate m..
    ENSG00000000457 SCY1 like pseudokina..
    ENSG00000000460 FIGNL1 interacting r..
    ENSG00000000938 FGR proto-oncogene, ..

## Pathway Analysis

For this analysis we need 3 more packages that I can install with
`BiocManager::install(c("pathview", "gage", "gageData"))`.

``` r
library(gage)
```

``` r
library(gageData)
library(pathview)
```

    ##############################################################################
    Pathview is an open source software package distributed under GNU General
    Public License version 3 (GPLv3). Details of GPLv3 is available at
    http://www.gnu.org/licenses/gpl-3.0.html. Particullary, users are required to
    formally cite the original Pathview paper (not just mention it) in publications
    or products. For details, do citation("pathview") within R.

    The pathview downloads and uses KEGG data. Non-academic uses may require a KEGG
    license agreement (details at http://www.kegg.jp/kegg/legal.html).
    ##############################################################################

As input gage wants a simple vector of importance (eg. our log2
fold-change values) that has the correct gene IDs set as the `names()`.

``` r
x <- c(1,5,10)
x
```

    [1]  1  5 10

``` r
names(x) <- c("student1", "student2", "student3")
x
```

    student1 student2 student3 
           1        5       10 

``` r
foldchanges <- res$log2FoldChange
names(foldchanges) <- res$entrez
```

``` r
# Load my gene-sets/pathways
data(kegg.sets.hs)
keggres = gage(foldchanges, gsets=kegg.sets.hs)
```

What is in our gage results?

``` r
attributes(keggres)
```

    $names
    [1] "greater" "less"    "stats"  

Look at the top 3 “down regulated” KEGG pathways

``` r
head(keggres$less, 3)
```

                                          p.geomean stat.mean        p.val
    hsa05332 Graft-versus-host disease 0.0004250607 -3.473335 0.0004250607
    hsa04940 Type I diabetes mellitus  0.0017820379 -3.002350 0.0017820379
    hsa05310 Asthma                    0.0020046180 -3.009045 0.0020046180
                                            q.val set.size         exp1
    hsa05332 Graft-versus-host disease 0.09053792       40 0.0004250607
    hsa04940 Type I diabetes mellitus  0.14232788       42 0.0017820379
    hsa05310 Asthma                    0.14232788       29 0.0020046180

We can take any of these pathways via their KEGG hsa ID and our
`foldchanges` vector and see how our genes map to the pathway.

``` r
pathview(
  gene.data = foldchanges,
  pathway.id = "05310",
  species = "hsa"
)
```

    'select()' returned 1:1 mapping between keys and columns

    Info: Working in directory /Users/archidhav/bimm143/bimm143_github/labs 10-12/class12

    Info: Writing image file hsa05310.pathview.png

![](hsa05310.pathview.png)

> **Q12.** Use Pathview to plot the top two down-ranked KEGG pathways.

The two highest-ranked pathways are **graft-versus-host disease** and
**type I diabetes mellitus**. Their adjusted q-values are about 0.091
and 0.142, respectively, so both are above 0.05.

``` r
pathview(
  gene.data = foldchanges,
  pathway.id = "05332",
  species = "hsa"
)
```

    'select()' returned 1:1 mapping between keys and columns

    Info: Working in directory /Users/archidhav/bimm143/bimm143_github/labs 10-12/class12

    Info: Writing image file hsa05332.pathview.png

``` r
pathview(
  gene.data = foldchanges,
  pathway.id = "04940",
  species = "hsa"
)
```

    'select()' returned 1:1 mapping between keys and columns

    Info: Working in directory /Users/archidhav/bimm143/bimm143_github/labs 10-12/class12

    Info: Writing image file hsa04940.pathview.png

![Graft-versus-host disease pathway](hsa05332.pathview.png)

![Type I diabetes mellitus pathway](hsa04940.pathview.png)
