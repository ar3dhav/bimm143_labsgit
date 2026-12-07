# class10
Architha Dhavala (TSS:200330036)

## Background

## Importing Candy Data

``` r
candy_file <- "candy-data.csv"
candy <- read.csv(candy_file, row.names = 1)
head(candy)
```

                 chocolate fruity caramel peanutyalmondy nougat crispedricewafer
    100 Grand            1      0       1              0      0                1
    3 Musketeers         1      0       0              0      1                0
    One dime             0      0       0              0      0                0
    One quarter          0      0       0              0      0                0
    Air Heads            0      1       0              0      0                0
    Almond Joy           1      0       0              1      0                0
                 hard bar pluribus sugarpercent pricepercent winpercent
    100 Grand       0   1        0        0.732        0.860   66.97173
    3 Musketeers    0   1        0        0.604        0.511   67.60294
    One dime        0   0        0        0.011        0.116   32.26109
    One quarter     0   0        0        0.011        0.511   46.11650
    Air Heads       0   0        0        0.906        0.511   52.34146
    Almond Joy      0   1        0        0.465        0.767   50.34755

## What is in the dataset?

> **Q1** How many different candy types are in this dataset?

There are 85 different candy types in this dataset.

``` r
nrow(candy)
```

    [1] 85

> **Q2** How many fruity candy types are in the dataset?

There are 38 fruity candy types in the dataset.

``` r
sum(candy$fruity)
```

    [1] 38

## What is your favorite candy?

> **Q3** What is your favorite candy (other than Twix) in the dataset
> and what is it’s winpercent value?

``` r
candy["Almond Joy", ]$winpercent
```

    [1] 50.34755

I like Almond Joy and the winpercent value is 50.34755

> **Q4** What is the winpercent value for “Kit Kat”?

``` r
candy["Kit Kat", ]$winpercent
```

    [1] 76.7686

> **Q5** What is the winpercent value for “Tootsie Roll Snack Bars”?

``` r
candy["Tootsie Roll Snack Bars", ]$winpercent
```

    [1] 49.6535

An alternate way of doing this:

``` r
library(dplyr)
```

    Attaching package: 'dplyr'

    The following objects are masked from 'package:stats':

        filter, lag

    The following objects are masked from 'package:base':

        intersect, setdiff, setequal, union

``` r
candy |> 
  filter(row.names(candy)=="Almond Joy") |> 
  select(winpercent)
```

               winpercent
    Almond Joy   50.34755

## The skimr::skim() function

``` r
library("skimr")
skim(candy)
```

|                                                  |       |
|:-------------------------------------------------|:------|
| Name                                             | candy |
| Number of rows                                   | 85    |
| Number of columns                                | 12    |
| \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_   |       |
| Column type frequency:                           |       |
| numeric                                          | 12    |
| \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_ |       |
| Group variables                                  | None  |

Data summary

**Variable type: numeric**

| skim_variable | n_missing | complete_rate | mean | sd | p0 | p25 | p50 | p75 | p100 | hist |
|:---|---:|---:|---:|---:|---:|---:|---:|---:|---:|:---|
| chocolate | 0 | 1 | 0.44 | 0.50 | 0.00 | 0.00 | 0.00 | 1.00 | 1.00 | ▇▁▁▁▆ |
| fruity | 0 | 1 | 0.45 | 0.50 | 0.00 | 0.00 | 0.00 | 1.00 | 1.00 | ▇▁▁▁▆ |
| caramel | 0 | 1 | 0.16 | 0.37 | 0.00 | 0.00 | 0.00 | 0.00 | 1.00 | ▇▁▁▁▂ |
| peanutyalmondy | 0 | 1 | 0.16 | 0.37 | 0.00 | 0.00 | 0.00 | 0.00 | 1.00 | ▇▁▁▁▂ |
| nougat | 0 | 1 | 0.08 | 0.28 | 0.00 | 0.00 | 0.00 | 0.00 | 1.00 | ▇▁▁▁▁ |
| crispedricewafer | 0 | 1 | 0.08 | 0.28 | 0.00 | 0.00 | 0.00 | 0.00 | 1.00 | ▇▁▁▁▁ |
| hard | 0 | 1 | 0.18 | 0.38 | 0.00 | 0.00 | 0.00 | 0.00 | 1.00 | ▇▁▁▁▂ |
| bar | 0 | 1 | 0.25 | 0.43 | 0.00 | 0.00 | 0.00 | 0.00 | 1.00 | ▇▁▁▁▂ |
| pluribus | 0 | 1 | 0.52 | 0.50 | 0.00 | 0.00 | 1.00 | 1.00 | 1.00 | ▇▁▁▁▇ |
| sugarpercent | 0 | 1 | 0.48 | 0.28 | 0.01 | 0.22 | 0.47 | 0.73 | 0.99 | ▇▇▇▇▆ |
| pricepercent | 0 | 1 | 0.47 | 0.29 | 0.01 | 0.26 | 0.47 | 0.65 | 0.98 | ▇▇▇▇▆ |
| winpercent | 0 | 1 | 50.32 | 14.71 | 22.45 | 39.14 | 47.83 | 59.86 | 84.18 | ▃▇▆▅▂ |

> **Q6.** Is there any variable/column that looks to be on a different
> scale to the majority of the other columns in the dataset?

Yes, the winpercent variable seems to be on a different scale as the
values seem much higher, for example the mean value is 50.31676381
compared to the other lower values which are on the zero to one value.

> **Q7.** What do you think a zero and one represent for the
> candy\$chocolate column?

The binary values 0 and 1 represent whether that candy has chocolate in
it, 1 being yes it does have chocolate and 0 being sort of a false value
where you know it does not have chocolate.

## Exploratory analysis

> **Q8.** Plot a histogram of winpercent values using both base R and
> ggplot2.

``` r
library(ggplot2)
ggplot(candy) +
  aes(winpercent) +
  geom_histogram(bins=12, fill="purple")
```

![](class09_files/figure-commonmark/unnamed-chunk-9-1.png)

``` r
hist(candy$winpercent)
```

![](class09_files/figure-commonmark/unnamed-chunk-10-1.png)

> **Q9.** Is the distribution of winpercent values symmetrical?

No, the distribution is not symmetrical according to the histograms.

> **Q10.** Is the center of the distribution above or below 50%?

``` r
summary(candy$winpercent)
```

       Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
      22.45   39.14   47.83   50.32   59.86   84.18 

The center of the distribution is slightly below 50% as the median is
47.83.

> **Q11.** On average is chocolate candy higher or lower ranked than
> fruit candy?

To check for the chocolate candy being ranked in comparison to fruity
candy, we can compare the mean and median. From the statistics we got,
the chocolate candy is ranked higher on average. Its mean win percentage
is 60.92% in comparison to 44.12% for fruity candy.

``` r
choc.inds <- as.logical(candy$chocolate)
fruit.inds <- as.logical(candy$fruity)

choc.win <- candy[choc.inds, ]$winpercent
fruit.win <- candy[fruit.inds, ]$winpercent

mean(choc.win)
```

    [1] 60.92153

``` r
mean(fruit.win)
```

    [1] 44.11974

> **Q12.** Is this difference statistically significant?

Yes, this is statistically significant because, p-value is given as
2.871e-08 which is lower than 0.05 which is the threshold. We can do a
t.test of the fruit.win and choc.win variables.

``` r
chocolate <- candy$winpercent[as.logical(candy$chocolate)]
mean(chocolate)
```

    [1] 60.92153

``` r
fruity <- candy$winpercent[as.logical(candy$fruity)]
mean(fruity)
```

    [1] 44.11974

``` r
t.test(chocolate, fruity)
```

        Welch Two Sample t-test

    data:  chocolate and fruity
    t = 6.2582, df = 68.882, p-value = 2.871e-08
    alternative hypothesis: true difference in means is not equal to 0
    95 percent confidence interval:
     11.44563 22.15795
    sample estimates:
    mean of x mean of y 
     60.92153  44.11974 

## Overall Candy Rankings

> **Q13.** What are the five least liked candy types in this set?

``` r
head(candy[order(candy$winpercent), ], n = 5)
```

                       chocolate fruity caramel peanutyalmondy nougat
    Nik L Nip                  0      1       0              0      0
    Boston Baked Beans         0      0       0              1      0
    Chiclets                   0      1       0              0      0
    Super Bubble               0      1       0              0      0
    Jawbusters                 0      1       0              0      0
                       crispedricewafer hard bar pluribus sugarpercent pricepercent
    Nik L Nip                         0    0   0        1        0.197        0.976
    Boston Baked Beans                0    0   0        1        0.313        0.511
    Chiclets                          0    0   0        1        0.046        0.325
    Super Bubble                      0    0   0        0        0.162        0.116
    Jawbusters                        0    1   0        1        0.093        0.511
                       winpercent
    Nik L Nip            22.44534
    Boston Baked Beans   23.41782
    Chiclets             24.52499
    Super Bubble         27.30386
    Jawbusters           28.12744

The five least liked candy types are Nik L Nip, Boston Baked Beans,
Chiclets, Super Bubble, Jawbusters.

> **Q14.** What are the top 5 all time favorite candy types out of this
> set?

``` r
head(candy[order(candy$winpercent, decreasing = TRUE), ], n = 5)
```

                              chocolate fruity caramel peanutyalmondy nougat
    Reese's Peanut Butter cup         1      0       0              1      0
    Reese's Miniatures                1      0       0              1      0
    Twix                              1      0       1              0      0
    Kit Kat                           1      0       0              0      0
    Snickers                          1      0       1              1      1
                              crispedricewafer hard bar pluribus sugarpercent
    Reese's Peanut Butter cup                0    0   0        0        0.720
    Reese's Miniatures                       0    0   0        0        0.034
    Twix                                     1    0   1        0        0.546
    Kit Kat                                  1    0   1        0        0.313
    Snickers                                 0    0   1        0        0.546
                              pricepercent winpercent
    Reese's Peanut Butter cup        0.651   84.18029
    Reese's Miniatures               0.279   81.86626
    Twix                             0.906   81.64291
    Kit Kat                          0.511   76.76860
    Snickers                         0.651   76.67378

The top 5 all time favorite candy types are Reese’s Peanut Butter cup,
Reese’s miniatures, Twix, Kit Kat, Snickers.

> **Q15.** Make a first barplot of candy ranking based on winpercent
> values.

``` r
library(ggplot2)

ggplot(candy) + 
  aes(winpercent, rownames(candy)) +
  geom_col()
```

![](class09_files/figure-commonmark/unnamed-chunk-16-1.png)

> **Q16** This is quite ugly, use the reorder() function to get the bars
> sorted by winpercent?

``` r
library(ggplot2)

ggplot(candy) + 
  aes(winpercent, reorder(rownames(candy), winpercent)) +
  geom_col()
```

![](class09_files/figure-commonmark/unnamed-chunk-17-1.png)

## Time to add some useful color

``` r
my_cols=rep("black", nrow(candy))
my_cols[as.logical(candy$chocolate)] = "darkgreen"
my_cols[as.logical(candy$bar)] = "pink"
my_cols[as.logical(candy$fruity)] = "darkblue"
my_cols
```

     [1] "pink"      "pink"      "black"     "black"     "darkblue"  "pink"     
     [7] "pink"      "black"     "black"     "darkblue"  "pink"      "darkblue" 
    [13] "darkblue"  "darkblue"  "darkblue"  "darkblue"  "darkblue"  "darkblue" 
    [19] "darkblue"  "black"     "darkblue"  "darkblue"  "darkgreen" "pink"     
    [25] "pink"      "pink"      "darkblue"  "darkgreen" "pink"      "darkblue" 
    [31] "darkblue"  "darkblue"  "darkgreen" "darkgreen" "darkblue"  "darkgreen"
    [37] "pink"      "pink"      "pink"      "pink"      "pink"      "darkblue" 
    [43] "pink"      "pink"      "darkblue"  "darkblue"  "pink"      "darkgreen"
    [49] "black"     "darkblue"  "darkblue"  "darkgreen" "darkgreen" "darkgreen"
    [55] "darkgreen" "darkblue"  "darkgreen" "black"     "darkblue"  "darkgreen"
    [61] "darkblue"  "darkblue"  "darkgreen" "darkblue"  "pink"      "pink"     
    [67] "darkblue"  "darkblue"  "darkblue"  "darkblue"  "black"     "black"    
    [73] "darkblue"  "darkblue"  "darkblue"  "darkgreen" "darkgreen" "pink"     
    [79] "darkblue"  "pink"      "darkblue"  "darkblue"  "darkblue"  "black"    
    [85] "darkgreen"

``` r
ggplot(candy) +
  aes(winpercent, reorder(rownames(candy), winpercent)) +
  geom_col(fill = my_cols) +
  ylab("")
```

![](class09_files/figure-commonmark/unnamed-chunk-18-1.png)

> **Q17.** What is the worst ranked chocolate candy?

``` r
chocolate_candy <- candy[as.logical(candy$chocolate), ]
head(chocolate_candy[order(chocolate_candy$winpercent), ], n = 1)
```

            chocolate fruity caramel peanutyalmondy nougat crispedricewafer hard
    Sixlets         1      0       0              0      0                0    0
            bar pluribus sugarpercent pricepercent winpercent
    Sixlets   0        1         0.22        0.081     34.722

Sixlets are the worst ranked chocolate candy.

> **Q18.** What is the best ranked fruity candy?

``` r
fruity_candy <- candy[as.logical(candy$fruity), ]
head(fruity_candy[order(fruity_candy$winpercent,
                       decreasing = TRUE), ], n = 1)
```

              chocolate fruity caramel peanutyalmondy nougat crispedricewafer hard
    Starburst         0      1       0              0      0                0    0
              bar pluribus sugarpercent pricepercent winpercent
    Starburst   0        1        0.151         0.22   67.03763

Starburst is the best ranked fruit candy.

## Taking a look at pricepercent

``` r
library(ggrepel)
ggplot(candy) +
  aes(winpercent, pricepercent, label=rownames(candy)) +
  geom_point(col = my_cols) +
  geom_text_repel(col = my_cols,size = 3.3,max.overlaps = 5)
```

![](class09_files/figure-commonmark/unnamed-chunk-21-1.png)

> **Q19.** Which candy type is the highest ranked in terms of winpercent
> for the least money - i.e. offers the most bang for your buck?

Reese’s Miniatures offer good bang for your buck because they have a
high win percentage of about 81.87% and a relatively low price
percentile of 0.279.

``` r
ord <- order(candy$pricepercent, decreasing = TRUE)
head( candy[ord,c(11,12)], n=5 )
```

                             pricepercent winpercent
    Nik L Nip                       0.976   22.44534
    Nestle Smarties                 0.976   37.88719
    Ring pop                        0.965   35.29076
    Hershey's Krackel               0.918   62.28448
    Hershey's Milk Chocolate        0.918   56.49050

``` r
library(dplyr)
candy |>
  arrange(-pricepercent) |> 
  select(pricepercent, winpercent) |> 
  head(n=5)
```

                             pricepercent winpercent
    Nik L Nip                       0.976   22.44534
    Nestle Smarties                 0.976   37.88719
    Ring pop                        0.965   35.29076
    Hershey's Krackel               0.918   62.28448
    Hershey's Milk Chocolate        0.918   56.49050

> **Q20.** What are the top 5 most expensive candy types in the dataset
> and of these which is the least popular?

They are Nik L Nip, Nestle Smarties, Ring pop, Hershey’s Krackel, and
Hershey’s Milk Chocolate. Nik L Nip is the least popular of these with a
win percentage of about 22.45%.

## Exploring the correlation structure

``` r
library(corrplot)
```

    corrplot 0.95 loaded

``` r
cij <- cor(candy)
corrplot(cij)
```

![](class09_files/figure-commonmark/unnamed-chunk-24-1.png)

> **Q22**Examining this plot what two variables are anti-correlated
> (i.e. have minus values)?

The two variables which are anti-correlated are chocolate and fruity.
This indicates that it is not common to have a merge of chocolate and
fruity, ex. chocolate candies which are fruity and vice versa.

> **Q23.** Use your corrplot result to make a prediction: which
> variables do you expect will have the largest contributions
> (i.e. loadings) to PC1 (i.e., drive the most separation between
> candies along the first principal component)?

I would expect chocolate, fruity and bar to contribute strongly to PC1.
Chocolate and bar are positively correlated, while fruity is negatively
correlated with chocolate, so these features could separate chocolate
bars from fruity candies.

## Principal Component Analysis

``` r
pca <- prcomp(candy, scale=T)
summary(pca)
```

    Importance of components:
                              PC1    PC2    PC3     PC4    PC5     PC6     PC7
    Standard deviation     2.0788 1.1378 1.1092 1.07533 0.9518 0.81923 0.81530
    Proportion of Variance 0.3601 0.1079 0.1025 0.09636 0.0755 0.05593 0.05539
    Cumulative Proportion  0.3601 0.4680 0.5705 0.66688 0.7424 0.79830 0.85369
                               PC8     PC9    PC10    PC11    PC12
    Standard deviation     0.74530 0.67824 0.62349 0.43974 0.39760
    Proportion of Variance 0.04629 0.03833 0.03239 0.01611 0.01317
    Cumulative Proportion  0.89998 0.93832 0.97071 0.98683 1.00000

``` r
library(ggrepel)

ggplot(pca$x) +
  aes(PC1, PC2, label = rownames(pca$x)) +
  geom_point(col = my_cols) +
  geom_text_repel(
    col = my_cols,
    size = 3.3,
    max.overlaps = 5
  )
```

![](class09_files/figure-commonmark/unnamed-chunk-26-1.png)

> **Q24.** Complete the code to generate the loadings plot above. What
> original variables are picked up strongly by PC1 in the positive
> direction? Do these make sense to you? Where did you see this
> relationship highlighted previously?

``` r
ggplot(pca$rotation) +
  aes(PC1, rownames(pca$rotation)) +
  geom_col() +
  ylab("")
```

![](class09_files/figure-commonmark/unnamed-chunk-27-1.png)

Fruity, pluribus, and hard have positive values on PC1, with fruity
having the strongest positive value Chocolate and bar have strong
negative loadings. This makes sense because PC1 separates fruity candies
from chocolate bars. I saw this relationship earlier in the correlation
plot where chocolate and fruity were negatively correlated and chocolate
and bar were positively correlated.

> **Q25.** Based on your exploratory analysis, correlation findings, and
> PCA results, what combination of characteristics appears to make a
> “winning” candy? How do these different analyses support or complement
> each other in reaching this conclusion?

I feel that chocolate candies with peanut butter or nuts or a crispy
wafer (like twix) seem to be popular in this dataset. The rankings show
that Reese’s, Twix, Kit Kat and Snickers are the top five candies, and
chocolate candies have a higher average win percentage than fruity
candies in comparision too. The correlation plot shows how candy
types/attributes relate to popularity while PCA separates
chocolate-based candies from fruity candies. In total, these analyses
suggest that chocolate-based attributes are commonly associated with
higher popularity with exceptions of course.
