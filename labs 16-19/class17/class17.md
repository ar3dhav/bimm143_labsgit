<div class="container-fluid main-container">

<div id="header">

<div class="btn-group pull-right float-right">

Code <span class="caret"></span>

- <a href="#" id="rmd-show-all-code">Show All Code</a>
- <a href="#" id="rmd-hide-all-code">Hide All Code</a>
- 
- <a href="#" id="rmd-download-source">Download Rmd</a>

</div>

# R Notebook

</div>

``` r
library(tximport)
library(ggplot2)

samples <- c("SRR2156848", "SRR2156849",
             "SRR2156850", "SRR2156851")

files <- file.path(paste0(samples, "_quant"), "abundance.h5")
names(files) <- samples

file.exists(files)
```

    [1] TRUE TRUE TRUE TRUE

<div id="importing-transcript-counts" class="section level2">

## Importing transcript counts

I imported the Kallisto results for the two control samples and two
CRISPR-treated samples.

``` r
txi.kallisto <- tximport(files, type = "kallisto", txOut = TRUE)

head(txi.kallisto$counts)
```

                    SRR2156848 SRR2156849 SRR2156850 SRR2156851
    ENST00000539570          0          0    0.00000          0
    ENST00000576455          0          0    2.62037          0
    ENST00000510508          0          0    0.00000          0
    ENST00000474471          0          1    1.00000          0
    ENST00000381700          0          0    0.00000          0
    ENST00000445946          0          0    0.00000          0

``` r
# Total estimated counts per sample
colSums(txi.kallisto$counts)
```

    SRR2156848 SRR2156849 SRR2156850 SRR2156851 
       2563611    2600800    2372309    2111474 

``` r
# Transcripts detected in at least one sample
sum(rowSums(txi.kallisto$counts) > 0)
```

    [1] 94561

</div>

<div id="principal-component-analysis" class="section level2">

## Principal component analysis

I removed transcripts with zero counts across all samples and those with
no variation. I then performed PCA after centering and scaling each
transcript, following the lab instructions.

``` r
# Remove transcripts with no detected expression
to.keep <- rowSums(txi.kallisto$counts) > 0
kset.nonzero <- txi.kallisto$counts[to.keep, ]

# Remove transcripts with no variation
keep2 <- apply(kset.nonzero, 1, sd) > 0
x <- kset.nonzero[keep2, ]

# Samples must be rows for PCA
pca <- prcomp(t(x), scale = TRUE)
summary(pca)
```

    Importance of components:
                                PC1      PC2      PC3   PC4
    Standard deviation     183.6379 177.3605 171.3020 1e+00
    Proportion of Variance   0.3568   0.3328   0.3104 1e-05
    Cumulative Proportion    0.3568   0.6895   1.0000 1e+00

</div>

<div id="pca-plots" class="section level2">

## PCA plots

``` r
pca.data <- data.frame(
  pca$x,
  sample = rownames(pca$x),
  condition = c("Control", "Control", "CRISPR", "CRISPR")
)

# Percentage of variance explained
variance <- round(100 * pca$sdev^2 / sum(pca$sdev^2), 1)

ggplot(pca.data, aes(PC1, PC2, color = condition)) +
  geom_point(size = 4) +
  labs(x = paste0("PC1 (", variance[1], "%)"),
       y = paste0("PC2 (", variance[2], "%)"),
       color = "Condition") +
  theme_minimal()
```

<img src="class17_media/7f7fb989564a94b77e1c2e5e240aa1de0e7d2147.png"
role="img" />

``` r

ggplot(pca.data, aes(PC1, PC3, color = condition)) +
  geom_point(size = 4) +
  labs(x = paste0("PC1 (", variance[1], "%)"),
       y = paste0("PC3 (", variance[3], "%)"),
       color = "Condition") +
  theme_minimal()
```

<img src="class17_media/9433cbabb3e0f38112bee15e98edaed120b2a674.png"
role="img" />

``` r

ggplot(pca.data, aes(PC2, PC3, color = condition)) +
  geom_point(size = 4) +
  labs(x = paste0("PC2 (", variance[2], "%)"),
       y = paste0("PC3 (", variance[3], "%)"),
       color = "Condition") +
  theme_minimal()
```

<img src="class17_media/dd5a8e1e49077fb3e25604058ed58874c6a091c7.png"
role="img" />

</div>

<div id="pca-interpretation" class="section level2">

## PCA interpretation

PC1 explains 35.7% of the variation and separates the control samples
from the CRISPR-treated samples. This suggests that the treatment is
associated with differences in transcript expression.

PC2 explains 33.3% of the variation and mainly separates the two control
samples. PC3 explains 31.0% and mainly separates the two CRISPR-treated
samples. Although the conditions separate along PC1, there is also
considerable variation between replicates. With only two samples per
condition, these plots alone cannot establish which transcripts are
differentially expressed.

</div>

<div id="rmd-source-code">

LS0tCnRpdGxlOiAiUiBOb3RlYm9vayIKb3V0cHV0OiBodG1sX25vdGVib29rCi0tLQpgYGB7cn0KbGlicmFyeSh0eGltcG9ydCkKbGlicmFyeShnZ3Bsb3QyKQoKc2FtcGxlcyA8LSBjKCJTUlIyMTU2ODQ4IiwgIlNSUjIxNTY4NDkiLAogICAgICAgICAgICAgIlNSUjIxNTY4NTAiLCAiU1JSMjE1Njg1MSIpCgpmaWxlcyA8LSBmaWxlLnBhdGgocGFzdGUwKHNhbXBsZXMsICJfcXVhbnQiKSwgImFidW5kYW5jZS5oNSIpCm5hbWVzKGZpbGVzKSA8LSBzYW1wbGVzCgpmaWxlLmV4aXN0cyhmaWxlcykKYGBgCgojIyBJbXBvcnRpbmcgdHJhbnNjcmlwdCBjb3VudHMKCkkgaW1wb3J0ZWQgdGhlIEthbGxpc3RvIHJlc3VsdHMgZm9yIHRoZSB0d28gY29udHJvbCBzYW1wbGVzIGFuZCB0d28gQ1JJU1BSLXRyZWF0ZWQgc2FtcGxlcy4KCmBgYHtyfQp0eGkua2FsbGlzdG8gPC0gdHhpbXBvcnQoZmlsZXMsIHR5cGUgPSAia2FsbGlzdG8iLCB0eE91dCA9IFRSVUUpCgpoZWFkKHR4aS5rYWxsaXN0byRjb3VudHMpCgojIFRvdGFsIGVzdGltYXRlZCBjb3VudHMgcGVyIHNhbXBsZQpjb2xTdW1zKHR4aS5rYWxsaXN0byRjb3VudHMpCgojIFRyYW5zY3JpcHRzIGRldGVjdGVkIGluIGF0IGxlYXN0IG9uZSBzYW1wbGUKc3VtKHJvd1N1bXModHhpLmthbGxpc3RvJGNvdW50cykgPiAwKQpgYGAKIyMgUHJpbmNpcGFsIGNvbXBvbmVudCBhbmFseXNpcwoKSSByZW1vdmVkIHRyYW5zY3JpcHRzIHdpdGggemVybyBjb3VudHMgYWNyb3NzIGFsbCBzYW1wbGVzIGFuZCB0aG9zZSB3aXRoIG5vIHZhcmlhdGlvbi4gSSB0aGVuIHBlcmZvcm1lZCBQQ0EgYWZ0ZXIgY2VudGVyaW5nIGFuZCBzY2FsaW5nIGVhY2ggdHJhbnNjcmlwdCwgZm9sbG93aW5nIHRoZSBsYWIgaW5zdHJ1Y3Rpb25zLgoKYGBge3J9CiMgUmVtb3ZlIHRyYW5zY3JpcHRzIHdpdGggbm8gZGV0ZWN0ZWQgZXhwcmVzc2lvbgp0by5rZWVwIDwtIHJvd1N1bXModHhpLmthbGxpc3RvJGNvdW50cykgPiAwCmtzZXQubm9uemVybyA8LSB0eGkua2FsbGlzdG8kY291bnRzW3RvLmtlZXAsIF0KCiMgUmVtb3ZlIHRyYW5zY3JpcHRzIHdpdGggbm8gdmFyaWF0aW9uCmtlZXAyIDwtIGFwcGx5KGtzZXQubm9uemVybywgMSwgc2QpID4gMAp4IDwtIGtzZXQubm9uemVyb1trZWVwMiwgXQoKIyBTYW1wbGVzIG11c3QgYmUgcm93cyBmb3IgUENBCnBjYSA8LSBwcmNvbXAodCh4KSwgc2NhbGUgPSBUUlVFKQpzdW1tYXJ5KHBjYSkKYGBgCgojIyBQQ0EgcGxvdHMKCmBgYHtyfQpwY2EuZGF0YSA8LSBkYXRhLmZyYW1lKAogIHBjYSR4LAogIHNhbXBsZSA9IHJvd25hbWVzKHBjYSR4KSwKICBjb25kaXRpb24gPSBjKCJDb250cm9sIiwgIkNvbnRyb2wiLCAiQ1JJU1BSIiwgIkNSSVNQUiIpCikKCiMgUGVyY2VudGFnZSBvZiB2YXJpYW5jZSBleHBsYWluZWQKdmFyaWFuY2UgPC0gcm91bmQoMTAwICogcGNhJHNkZXZeMiAvIHN1bShwY2Ekc2Rldl4yKSwgMSkKCmdncGxvdChwY2EuZGF0YSwgYWVzKFBDMSwgUEMyLCBjb2xvciA9IGNvbmRpdGlvbikpICsKICBnZW9tX3BvaW50KHNpemUgPSA0KSArCiAgbGFicyh4ID0gcGFzdGUwKCJQQzEgKCIsIHZhcmlhbmNlWzFdLCAiJSkiKSwKICAgICAgIHkgPSBwYXN0ZTAoIlBDMiAoIiwgdmFyaWFuY2VbMl0sICIlKSIpLAogICAgICAgY29sb3IgPSAiQ29uZGl0aW9uIikgKwogIHRoZW1lX21pbmltYWwoKQoKZ2dwbG90KHBjYS5kYXRhLCBhZXMoUEMxLCBQQzMsIGNvbG9yID0gY29uZGl0aW9uKSkgKwogIGdlb21fcG9pbnQoc2l6ZSA9IDQpICsKICBsYWJzKHggPSBwYXN0ZTAoIlBDMSAoIiwgdmFyaWFuY2VbMV0sICIlKSIpLAogICAgICAgeSA9IHBhc3RlMCgiUEMzICgiLCB2YXJpYW5jZVszXSwgIiUpIiksCiAgICAgICBjb2xvciA9ICJDb25kaXRpb24iKSArCiAgdGhlbWVfbWluaW1hbCgpCgpnZ3Bsb3QocGNhLmRhdGEsIGFlcyhQQzIsIFBDMywgY29sb3IgPSBjb25kaXRpb24pKSArCiAgZ2VvbV9wb2ludChzaXplID0gNCkgKwogIGxhYnMoeCA9IHBhc3RlMCgiUEMyICgiLCB2YXJpYW5jZVsyXSwgIiUpIiksCiAgICAgICB5ID0gcGFzdGUwKCJQQzMgKCIsIHZhcmlhbmNlWzNdLCAiJSkiKSwKICAgICAgIGNvbG9yID0gIkNvbmRpdGlvbiIpICsKICB0aGVtZV9taW5pbWFsKCkKYGBgCgojIyBQQ0EgaW50ZXJwcmV0YXRpb24KClBDMSBleHBsYWlucyAzNS43JSBvZiB0aGUgdmFyaWF0aW9uIGFuZCBzZXBhcmF0ZXMgdGhlIGNvbnRyb2wgc2FtcGxlcyBmcm9tIHRoZSBDUklTUFItdHJlYXRlZCBzYW1wbGVzLiBUaGlzIHN1Z2dlc3RzIHRoYXQgdGhlIHRyZWF0bWVudCBpcyBhc3NvY2lhdGVkIHdpdGggZGlmZmVyZW5jZXMgaW4gdHJhbnNjcmlwdCBleHByZXNzaW9uLgoKUEMyIGV4cGxhaW5zIDMzLjMlIG9mIHRoZSB2YXJpYXRpb24gYW5kIG1haW5seSBzZXBhcmF0ZXMgdGhlIHR3byBjb250cm9sIHNhbXBsZXMuIFBDMyBleHBsYWlucyAzMS4wJSBhbmQgbWFpbmx5IHNlcGFyYXRlcyB0aGUgdHdvIENSSVNQUi10cmVhdGVkIHNhbXBsZXMuIEFsdGhvdWdoIHRoZSBjb25kaXRpb25zIHNlcGFyYXRlIGFsb25nIFBDMSwgdGhlcmUgaXMgYWxzbyBjb25zaWRlcmFibGUgdmFyaWF0aW9uIGJldHdlZW4gcmVwbGljYXRlcy4gV2l0aCBvbmx5IHR3byBzYW1wbGVzIHBlciBjb25kaXRpb24sIHRoZXNlIHBsb3RzIGFsb25lIGNhbm5vdCBlc3RhYmxpc2ggd2hpY2ggdHJhbnNjcmlwdHMgYXJlIGRpZmZlcmVudGlhbGx5IGV4cHJlc3NlZC4KCg==

</div>

</div>
