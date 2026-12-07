# class07
Architha Dhavala (TSS:200330036)
2026-10-20

## Background

Today we will explore some core machine learning methods that are very
popular in bioinformatics. These include clustering and dimensionality
reduction.

## K-means

The main function in base R for K-means clustering is called `kmeans()`.
Before we go too deep, let’s make up some simple data that we can
cluster and know if we are getting good results or not.

``` r
rnorm(10)
```

     [1]  2.2243232 -0.1505752  1.6708599 -0.1484339 -0.8377958 -0.6092041
     [7] -0.9931128  0.5529841  2.1060139  0.1390043

``` r
hist(rnorm(1000))
```

![](class07_files/figure-commonmark/unnamed-chunk-2-1.png)

Give me 30 points centered at -3 and a second set with a mean of +3.

``` r
rnorm(30, mean=-3)
```

     [1] -2.8662311 -4.0367892 -1.5355511 -2.8120012 -2.9323094 -2.9686478
     [7] -3.4679795 -3.9035522 -4.2790830 -3.9301105 -2.3595055 -2.0996259
    [13] -3.0709713 -2.4127638 -2.0390380 -0.4251596 -1.9404379 -2.1537276
    [19] -3.5113129 -2.6170332 -6.0021522 -2.2521149 -3.1638928 -5.3596638
    [25] -2.6106763 -2.9317530 -4.6387259 -3.8417441 -1.5028022 -2.6055848

``` r
rnorm(30, mean=+3)
```

     [1] 3.542470 3.755100 1.785191 4.238753 5.460852 2.326450 1.681805 3.548698
     [9] 2.104647 3.334283 4.326881 2.959213 3.068087 3.195146 1.753512 2.800726
    [17] 2.693203 2.203418 3.581519 3.732178 5.297762 2.669241 4.256331 2.912499
    [25] 3.684990 1.671407 2.649068 3.169436 2.328372 2.542865

``` r
tmp <- c (rnorm(30, mean=-3), rnorm(30, mean=+3))
x <- cbind(x=tmp, y=rev(tmp))
x
```

                  x         y
     [1,] -3.075010  4.584575
     [2,] -3.647649  1.872346
     [3,] -4.483697  1.569263
     [4,] -4.362368  3.924932
     [5,] -4.105220  2.188536
     [6,] -1.196856  2.397670
     [7,] -2.116416  1.275257
     [8,] -2.887977  2.630140
     [9,] -1.922277  2.154905
    [10,] -3.331144  3.199771
    [11,] -4.735812  2.522452
    [12,] -4.948941  2.021037
    [13,] -2.106130  2.712672
    [14,] -3.868814  2.683468
    [15,] -3.283773  1.756656
    [16,] -2.126888  3.605514
    [17,] -2.317847  2.148924
    [18,] -3.135212  3.649838
    [19,] -3.308071  2.935571
    [20,] -3.366512  3.540994
    [21,] -2.506627  2.289263
    [22,] -1.964932  2.145549
    [23,] -2.846717  3.352999
    [24,] -2.704739  2.359525
    [25,] -5.095674  2.452854
    [26,] -2.714384  1.817853
    [27,] -3.537173  1.233368
    [28,] -2.566445  3.745142
    [29,] -4.027769  6.066936
    [30,] -3.238881  3.022351
    [31,]  3.022351 -3.238881
    [32,]  6.066936 -4.027769
    [33,]  3.745142 -2.566445
    [34,]  1.233368 -3.537173
    [35,]  1.817853 -2.714384
    [36,]  2.452854 -5.095674
    [37,]  2.359525 -2.704739
    [38,]  3.352999 -2.846717
    [39,]  2.145549 -1.964932
    [40,]  2.289263 -2.506627
    [41,]  3.540994 -3.366512
    [42,]  2.935571 -3.308071
    [43,]  3.649838 -3.135212
    [44,]  2.148924 -2.317847
    [45,]  3.605514 -2.126888
    [46,]  1.756656 -3.283773
    [47,]  2.683468 -3.868814
    [48,]  2.712672 -2.106130
    [49,]  2.021037 -4.948941
    [50,]  2.522452 -4.735812
    [51,]  3.199771 -3.331144
    [52,]  2.154905 -1.922277
    [53,]  2.630140 -2.887977
    [54,]  1.275257 -2.116416
    [55,]  2.397670 -1.196856
    [56,]  2.188536 -4.105220
    [57,]  3.924932 -4.362368
    [58,]  1.569263 -4.483697
    [59,]  1.872346 -3.647649
    [60,]  4.584575 -3.075010

``` r
plot(x)
```

![](class07_files/figure-commonmark/unnamed-chunk-5-1.png)

``` r
kmeans(x, centers = 2)
```

    K-means clustering with 2 clusters of sizes 30, 30

    Cluster means:
              x         y
    1  2.728679 -3.184332
    2 -3.184332  2.728679

    Clustering vector:
     [1] 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 1 1 1 1 1 1 1 1
    [39] 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1

    Within cluster sum of squares by cluster:
    [1] 58.04844 58.04844
     (between_SS / total_SS =  90.0 %)

    Available components:

    [1] "cluster"      "centers"      "totss"        "withinss"     "tot.withinss"
    [6] "betweenss"    "size"         "iter"         "ifault"      

> **Q. How many points are in each cluster?**

``` r
k <- kmeans(x, centers=2)
```

``` r
k$size
```

    [1] 30 30

> **Q. What component of your results object details cluster
> membership?**

The `cluster` component shows which cluster each point belongs to.

``` r
k$cluster
```

     [1] 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 1 1 1 1 1 1 1 1
    [39] 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1

> **Q. What component of your results object details cluster centers?**

The `centers` component gives the coordinates of each cluster center.

``` r
k$centers
```

              x         y
    1  2.728679 -3.184332
    2 -3.184332  2.728679

> **Q. Make a results figure of our data with points colored by cluster
> along with cluster centers.**

``` r
plot(x, col = k$cluster)
points(k$centers, col="blue", pch=15)
```

![](class07_files/figure-commonmark/unnamed-chunk-11-1.png)

> **Q. Run kmeans again and cluster into 4 clusters, producing a results
> figure with points colored by cluster and showing the cluster
> centers.**

``` r
k4 <- kmeans(x, centers=4)
k4
```

    K-means clustering with 4 clusters of sizes 22, 14, 8, 16

    Cluster means:
              x         y
    1  2.655949 -2.722803
    2 -2.502405  2.171403
    3  2.928685 -4.453537
    4 -3.781018  3.216295

    Clustering vector:
     [1] 4 2 4 4 4 2 2 2 2 4 4 4 2 4 2 2 2 4 4 4 2 2 4 2 4 2 2 4 4 4 1 3 1 1 1 3 1 1
    [39] 1 1 1 1 1 1 1 1 3 1 3 3 1 1 1 1 1 3 3 3 1 1

    Within cluster sum of squares by cluster:
    [1] 24.13526 10.76985 15.90354 26.91960
     (between_SS / total_SS =  93.3 %)

    Available components:

    [1] "cluster"      "centers"      "totss"        "withinss"     "tot.withinss"
    [6] "betweenss"    "size"         "iter"         "ifault"      

``` r
plot(x, col = k4$cluster)
points(k4$centers, col="blue", pch=15)
```

![](class07_files/figure-commonmark/unnamed-chunk-13-1.png)

You need to tell K-means the number of clusters by setting the `centers`
argument.

One approach is to try different values for centers and then pick the
best one.

``` r
ans <- NULL
for(i in 1:10){
  km <- kmeans(x, centers=i)
  ans <- c(ans, km$tot.withinss)
}

plot(ans, typ = "o",
     xlab="Number of clusters",
     ylab="Total sum of Squares Distance")
```

![](class07_files/figure-commonmark/unnamed-chunk-14-1.png)

## Hierarchical Clustering

The main function in base R for hierarchical clustering is called
`hclust()`. This function does not take your raw data for clustering.
You must first build a distance matrix from your data and pass this as
input for `hclust()`.

``` r
d <- dist(x)
hc <- hclust(d)
hc
```

    Call:
    hclust(d = d)

    Cluster method   : complete 
    Distance         : euclidean 
    Number of objects: 60 

``` r
plot(hc)
```

![](class07_files/figure-commonmark/unnamed-chunk-16-1.png)

``` r
plot(hc)
abline(h=8, col="red")
```

![](class07_files/figure-commonmark/unnamed-chunk-17-1.png)

Once we have our `hclust` object, we can cut the tree to obtain
clusters.

``` r
cutree(hc, h=0)
```

     [1]  1  2  3  4  5  6  7  8  9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25
    [26] 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50
    [51] 51 52 53 54 55 56 57 58 59 60

You can use either the `h=` or `k=` arguments in `cutree()`.

``` r
cutree(hc, k=4)
```

     [1] 1 2 2 1 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 1 2 3 4 3 3 3 3 3 3
    [39] 3 3 3 3 3 3 3 3 3 3 3 3 3 3 3 3 3 3 4 3 3 4

> **Q. Make a plot of input data x with your clusters from hclust(),
> colored by cluster membership from cutting the tree.**

``` r
grps <- cutree(hc, h=8)
plot(x, col=grps)
```

![](class07_files/figure-commonmark/unnamed-chunk-20-1.png)

## Principal Component Analysis (PCA)

PCA is a dimensionality reduction method that is popular for revealing
patterns in complex datasets.

## Analysis of UK food data

Let’s look at some data on eating habits of folks from the UK to see if
there are patterns and trends that make some regions distinct from
others.

## Data import

The data is made available in CSV format, so we can use `read.csv()`.

``` r
x <- read.csv("https://tinyurl.com/UK-foods", row.names=1)
x
```

                        England Wales Scotland N.Ireland
    Cheese                  105   103      103        66
    Carcass_meat            245   227      242       267
    Other_meat              685   803      750       586
    Fish                    147   160      122        93
    Fats_and_oils           193   235      184       209
    Sugars                  156   175      147       139
    Fresh_potatoes          720   874      566      1033
    Fresh_Veg               253   265      171       143
    Other_Veg               488   570      418       355
    Processed_potatoes      198   203      220       187
    Processed_Veg           360   365      337       334
    Fresh_fruit            1102  1137      957       674
    Cereals                1472  1582     1462      1494
    Beverages                57    73       53        47
    Soft_drinks            1374  1256     1572      1506
    Alcoholic_drinks        375   475      458       135
    Confectionery            54    64       62        41

> **Q1. How many rows and columns are in your new data frame named x?
> What R functions could you use to answer this question?**

``` r
nrow(x)
```

    [1] 17

``` r
ncol(x)
```

    [1] 4

There are 17 rows and 4 columns because I imported the first column as
row names. Without setting the row names during import, there would
initially be 5 columns. I can use `nrow()`, `ncol()`, or `dim()` to
check the dimensions.

``` r
head(x)
```

                   England Wales Scotland N.Ireland
    Cheese             105   103      103        66
    Carcass_meat       245   227      242       267
    Other_meat         685   803      750       586
    Fish               147   160      122        93
    Fats_and_oils      193   235      184       209
    Sugars             156   175      147       139

> **Q2. Which approach to solving the row-names problem do you prefer
> and why? Is one approach more robust than another under certain
> circumstances?**

I think `row.names=1` is better in `read.csv()` because the first column
is assigned as row names during import. This avoids having to remove the
first column afterward. It is also safer to rerun because repeatedly
using `x <- x[,-1]` would keep deleting columns.

## Barplots

``` r
barplot(as.matrix(x), beside=TRUE, col=rainbow(nrow(x)))
```

![](class07_files/figure-commonmark/unnamed-chunk-24-1.png)

> **Q3. Changing what optional argument in the above barplot() function
> results in a stacked barplot?**

When we change `beside=TRUE` to `beside=FALSE`, it makes the bars
stacked instead of side by side. Leaving out this argument also produces
stacked bars because `FALSE` is the default.

``` r
barplot(as.matrix(x), beside=F,col=rainbow(nrow(x)))
```

![](class07_files/figure-commonmark/unnamed-chunk-25-1.png)

## Barplots with ggplot

``` r
library(ggplot2)

x_long <- data.frame(
  Food=rep(rownames(x), times=ncol(x)),
  Country=rep(colnames(x), each=nrow(x)),
  Consumption=as.vector(as.matrix(x))
)

ggplot(x_long) +
  aes(x=Country, y=Consumption, fill=Food) +
  geom_col(position="dodge") +
  theme_bw()
```

![](class07_files/figure-commonmark/unnamed-chunk-26-1.png)

> **Q4. Changing what optional argument in the above ggplot code results
> in a stacked barplot?**

Changing `position="dodge"` to `position="stack"` makes the bars
stacked. Removing the position argument also works because stacking is
the default for `geom_col()`.

``` r
ggplot(x_long) +
  aes(x=Country, y=Consumption, fill=Food) +
  geom_col(position="stack") +
  theme_bw()
```

![](class07_files/figure-commonmark/unnamed-chunk-27-1.png)

## Pairs plots and heatmaps

One plot that can be useful for relatively small datasets is a pairs
plot.

``` r
pairs(x, col=rainbow(nrow(x)), pch=16)
```

![](class07_files/figure-commonmark/unnamed-chunk-28-1.png)

> **Q5. Can you make sense of the pairs plot? What does it mean if a
> given point lies on the diagonal for a given plot?**

Each panel compares food consumption between two countries, and each
point represents a food type. A point on the diagonal where x equals y
means that both countries consume the same amount of that food.

``` r
library(pheatmap)
pheatmap(as.matrix(x))
```

![](class07_files/figure-commonmark/unnamed-chunk-29-1.png)

> **Q6. Based on the pairs and heatmap figures, which countries cluster
> together, and what does this suggest about their food consumption
> patterns? Can you easily tell the main differences between Northern
> Ireland and the other countries?**

England, Wales, and Scotland group together more closely, suggesting
that their food consumption patterns are more similar. Northern Ireland
is more different from the others. I can see some differences, but it is
difficult to tell which foods explain the main differences just from
these plots.

## PCA to the rescue!

The main function in base R for PCA is called `prcomp()`.

``` r
pca <- prcomp(t(x))
```

``` r
summary(pca)
```

    Importance of components:
                                PC1      PC2      PC3       PC4
    Standard deviation     324.1502 212.7478 73.87622 2.921e-14
    Proportion of Variance   0.6744   0.2905  0.03503 0.000e+00
    Cumulative Proportion    0.6744   0.9650  1.00000 1.000e+00

``` r
attributes(pca)
```

    $names
    [1] "sdev"     "rotation" "center"   "scale"    "x"       

    $class
    [1] "prcomp"

``` r
pca$x
```

                     PC1         PC2        PC3           PC4
    England   -144.99315   -2.532999 105.768945 -9.152022e-15
    Wales     -240.52915 -224.646925 -56.475555  5.560040e-13
    Scotland   -91.86934  286.081786 -44.415495 -6.638419e-13
    N.Ireland  477.39164  -58.901862  -4.877895  1.329771e-13

``` r
plot(pca$x[,1], pca$x[,2])
```

![](class07_files/figure-commonmark/unnamed-chunk-34-1.png)

``` r
library(ggplot2)
ggplot(pca$x) +
  aes(PC1, PC2) +
  geom_point(col=c("darkorange","red","blue","green"))
```

![](class07_files/figure-commonmark/unnamed-chunk-35-1.png)

> **Q7. Complete the code to generate a plot of PC1 versus PC2 with
> country labels.**

``` r
df <- as.data.frame(pca$x)
df$Country <- rownames(df)

ggplot(df) +
  aes(x=PC1, y=PC2, label=Country) +
  geom_point(size=3) +
  geom_text(vjust=-0.5) +
  xlim(-270, 500) +
  xlab("PC1") +
  ylab("PC2") +
  theme_bw()
```

![](class07_files/figure-commonmark/unnamed-chunk-36-1.png)

> **Q8. Customize your plot so that the colors of the country names
> match the colors in the UK and Ireland map and table.**

``` r
country_colors <- c(
  "England"="orange",
  "Wales"="lightpink",
  "Scotland"="lightblue",
  "N.Ireland"="lightgreen"
)

ggplot(df) +
  aes(x=PC1, y=PC2, label=Country, color=Country) +
  geom_point(size=3) +
  geom_text(vjust=-0.5, show.legend=FALSE) +
  scale_color_manual(values=country_colors) +
  xlim(-270, 500) +
  xlab("PC1") +
  ylab("PC2") +
  theme_bw()
```

![](class07_files/figure-commonmark/unnamed-chunk-37-1.png)

PC1 explains about 67.4% of the variation, and PC2 explains about 29.1%.
Together, they explain about 96.5% of the variation, so these two
components capture most of the differences in the dataset.

## Scree plot

``` r
v <- round(pca$sdev^2 / sum(pca$sdev^2) * 100)
v
```

    [1] 67 29  4  0

``` r
variance_df <- data.frame(
  PC=factor(
    paste0("PC", 1:length(v)),
    levels=paste0("PC", 1:length(v))
  ),
  Variance=v
)

ggplot(variance_df) +
  aes(x=PC, y=Variance) +
  geom_col(fill="steelblue") +
  xlab("Principal Component") +
  ylab("Percent Variation") +
  theme_bw()
```

![](class07_files/figure-commonmark/unnamed-chunk-39-1.png)

## Variable loadings

A loadings plot shows how the original variables contribute to each PC
axis. This information is stored in `pca$rotation`.

``` r
pca$rotation
```

                                 PC1          PC2         PC3          PC4
    Cheese              -0.056955380  0.016012850  0.02394295 -0.409382587
    Carcass_meat         0.047927628  0.013915823  0.06367111  0.729481922
    Other_meat          -0.258916658 -0.015331138 -0.55384854  0.331001134
    Fish                -0.084414983 -0.050754947  0.03906481  0.022375878
    Fats_and_oils       -0.005193623 -0.095388656 -0.12522257  0.034512161
    Sugars              -0.037620983 -0.043021699 -0.03605745  0.024943337
    Fresh_potatoes       0.401402060 -0.715017078 -0.20668248  0.021396007
    Fresh_Veg           -0.151849942 -0.144900268  0.21382237  0.001606882
    Other_Veg           -0.243593729 -0.225450923 -0.05332841  0.031153231
    Processed_potatoes  -0.026886233  0.042850761 -0.07364902 -0.017379680
    Processed_Veg       -0.036488269 -0.045451802  0.05289191  0.021250980
    Fresh_fruit         -0.632640898 -0.177740743  0.40012865  0.227657348
    Cereals             -0.047702858 -0.212599678 -0.35884921  0.100043319
    Beverages           -0.026187756 -0.030560542 -0.04135860 -0.018382072
    Soft_drinks          0.232244140  0.555124311 -0.16942648  0.222319484
    Alcoholic_drinks    -0.463968168  0.113536523 -0.49858320 -0.273126013
    Confectionery       -0.029650201  0.005949921 -0.05232164  0.001890737

``` r
ggplot(pca$rotation) +
  aes(PC1, row.names(pca$rotation)) +
  geom_col()
```

![](class07_files/figure-commonmark/unnamed-chunk-41-1.png)

> **Q9. Generate a similar loadings plot for PC2. What two food groups
> feature prominently, and what does PC2 mainly tell us about?**

``` r
ggplot(pca$rotation) +
  aes(PC2, reorder(row.names(pca$rotation), PC2)) +
  geom_col(fill="steelblue") +
  xlab("PC2 Loading Score") +
  ylab("") +
  theme_bw()
```

![](class07_files/figure-commonmark/unnamed-chunk-42-1.png)

Fresh potatoes and soft drinks contribute the most to PC2. PC2 mainly
separates Wales and Scotland. Scotland consumes more soft drinks and
fewer fresh potatoes than Wales.

## PCA of RNA-seq data

``` r
rna.data <- read.csv(
  "https://tinyurl.com/expression-CSV",
  row.names=1
)

head(rna.data)
```

           wt1 wt2  wt3  wt4 wt5 ko1 ko2 ko3 ko4 ko5
    gene1  439 458  408  429 420  90  88  86  90  93
    gene2  219 200  204  210 187 427 423 434 433 426
    gene3 1006 989 1030 1017 973 252 237 238 226 210
    gene4  783 792  829  856 760 849 856 835 885 894
    gene5  181 249  204  244 225 277 305 272 270 279
    gene6  460 502  491  491 493 612 594 577 618 638

> **Q10. How many genes and samples are in this dataset? How many PCs do
> you think it will take to have a useful overview of this dataset?**

``` r
nrow(rna.data)
```

    [1] 100

``` r
ncol(rna.data)
```

    [1] 10

There are 100 genes and 10 samples. PC1 alone explains about 92.6% of
the variation, so it captures the main pattern. Using PC1 and PC2
together gives a useful overview and explains about 94.9% of the
variation.

``` r
rna.pca <- prcomp(t(rna.data), scale=TRUE)
summary(rna.pca)
```

    Importance of components:
                              PC1    PC2     PC3     PC4     PC5     PC6     PC7
    Standard deviation     9.6237 1.5198 1.05787 1.05203 0.88062 0.82545 0.80111
    Proportion of Variance 0.9262 0.0231 0.01119 0.01107 0.00775 0.00681 0.00642
    Cumulative Proportion  0.9262 0.9493 0.96045 0.97152 0.97928 0.98609 0.99251
                               PC8     PC9    PC10
    Standard deviation     0.62065 0.60342 3.3e-15
    Proportion of Variance 0.00385 0.00364 0.0e+00
    Cumulative Proportion  0.99636 1.00000 1.0e+00

``` r
rna_df <- as.data.frame(rna.pca$x)
rna_df$Sample <- rownames(rna_df)
rna_df$Condition <- substr(rna_df$Sample, 1, 2)

rna_variance <- round(
  rna.pca$sdev^2 / sum(rna.pca$sdev^2) * 100,
  1
)

ggplot(rna_df) +
  aes(x=PC1, y=PC2, color=Condition, label=Sample) +
  geom_point(size=3) +
  geom_text(vjust=-0.5, show.legend=FALSE) +
  scale_color_manual(values=c("wt"="red", "ko"="blue")) +
  xlab(paste0("PC1 (", rna_variance[1], "%)")) +
  ylab(paste0("PC2 (", rna_variance[2], "%)")) +
  theme_bw()
```

![](class07_files/figure-commonmark/unnamed-chunk-46-1.png)

The wild-type and knockout samples form two separate groups. This
suggests that gene expression differs between the two conditions.
