# Analyzing sequencing data in the cloud

Architha Dhavala (TSN: 200330036)

```r
library(tximport)
library(ggplot2)

samples <- c("SRR2156848", "SRR2156849",
             "SRR2156850", "SRR2156851")

files <- file.path(paste0(samples, "_quant"), "abundance.h5")
names(files) <- samples

file.exists(files)
```

```text
## [1] TRUE TRUE TRUE TRUE
```

## Importing transcript counts

I imported the Kallisto results for the two control samples and two CRISPR-treated samples.

```r
txi.kallisto <- tximport(files, type = "kallisto", txOut = TRUE)
```

```text
## 1 2 3 4
```

```r
head(txi.kallisto$counts)
```

```text
##                 SRR2156848 SRR2156849 SRR2156850 SRR2156851
## ENST00000539570          0          0    0.00000          0
## ENST00000576455          0          0    2.62037          0
## ENST00000510508          0          0    0.00000          0
## ENST00000474471          0          1    1.00000          0
## ENST00000381700          0          0    0.00000          0
## ENST00000445946          0          0    0.00000          0
```

```r
# Total estimated counts per sample
colSums(txi.kallisto$counts)
```

```text
## SRR2156848 SRR2156849 SRR2156850 SRR2156851
##    2563611    2600800    2372309    2111474
```

```r
# Transcripts detected in at least one sample
sum(rowSums(txi.kallisto$counts) > 0)
```

```text
## [1] 94561
```

## Principal component analysis

I removed transcripts with zero counts across all samples and those with no variation. I then performed PCA after centering and scaling each transcript, following the lab instructions.

```r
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

```text
## Importance of components:
##                             PC1      PC2      PC3   PC4
## Standard deviation     183.6379 177.3605 171.3020 1e+00
## Proportion of Variance   0.3568   0.3328   0.3104 1e-05
## Cumulative Proportion    0.3568   0.6895   1.0000 1e+00
```

## PCA plots

```r
pca.data <- data.frame(
  pca$x,
  sample = rownames(pca$x),
  condition = c("Control", "Control", "CRISPR", "CRISPR")
)

# Percentage of variance explained
variance <- round(100 * pca$sdev^2 / sum(pca$sdev^2), 1)
```

```r
ggplot(pca.data, aes(PC1, PC2, color = condition)) +
  geom_point(size = 4) +
  labs(x = paste0("PC1 (", variance[1], "%)"),
       y = paste0("PC2 (", variance[2], "%)"),
       color = "Condition") +
  theme_minimal()
```

![PC1 versus PC2, colored by condition](class16_media/pca_1.png)

```r
ggplot(pca.data, aes(PC1, PC3, color = condition)) +
  geom_point(size = 4) +
  labs(x = paste0("PC1 (", variance[1], "%)"),
       y = paste0("PC3 (", variance[3], "%)"),
       color = "Condition") +
  theme_minimal()
```

![PC1 versus PC3, colored by condition](class16_media/pca_2.png)

```r
ggplot(pca.data, aes(PC2, PC3, color = condition)) +
  geom_point(size = 4) +
  labs(x = paste0("PC2 (", variance[2], "%)"),
       y = paste0("PC3 (", variance[3], "%)"),
       color = "Condition") +
  theme_minimal()
```

![PC2 versus PC3, colored by condition](class16_media/pca_3.png)

## PCA interpretation

PC1 explains 35.7% of the variation and separates the control samples from the CRISPR-treated samples.
This suggests that the treatment is associated with differences in transcript expression.
PC2 explains 33.3% of the variation and mainly separates the two control samples. PC3 explains 31.0% and
mainly separates the two CRISPR-treated samples. Although the conditions separate along PC1, there is
also considerable variation between replicates. With only two samples per condition, these plots alone cannot
establish which transcripts are differentially expressed.
