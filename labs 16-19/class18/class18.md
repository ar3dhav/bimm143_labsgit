# class18
Architha Dhavala (TSN: 200330036)

## Background

Pertussis (more commonly known as whooping cough) is a highly contagious
respiratory disease caused by the bacterium Bordetella pertussis (Figure
1). People of all ages can be infected leading to violent coughing fits
followed by a characteristic high-pitched “whoop” like intake of breath.
Children have the highest risk for severe complications and death.
Recent estimates from the WHO indicate that ~16 million cases and
200,000 infant deaths are due to pertussis annually (Black et al. 2010).

``` r
library(ggplot2)
library(dplyr)
```

    Attaching package: 'dplyr'

    The following objects are masked from 'package:stats':

        filter, lag

    The following objects are masked from 'package:base':

        intersect, setdiff, setequal, union

``` r
library(jsonlite)
library(lubridate)
```

    Attaching package: 'lubridate'

    The following objects are masked from 'package:base':

        date, intersect, setdiff, union

> *Q1.* Using either the archival file (pertussis.csv)or the most recent
> data on the NNDSS assign the CDC pertussis case number data to a data
> frame called cdc and use ggplot to make a plot of cases numbers over
> time.

``` r
library(readr)

cdc <- read_csv("pertussis.csv")
```

    Rows: 104 Columns: 3
    ── Column specification ────────────────────────────────────────────────────────
    Delimiter: ","
    chr (1): Status
    dbl (1): Year
    num (1): Cases

    ℹ Use `spec()` to retrieve the full column specification for this data.
    ℹ Specify the column types or set `show_col_types = FALSE` to quiet this message.

``` r
#head(cdc)

library(ggplot2)
ggplot(cdc) +
  aes(Year, Cases) +
  geom_line() +
  geom_vline(xintercept = 2020, col ="gray") +
  geom_vline(xintercept = 1948, col ="blue") +
  geom_vline(xintercept = 1992, col ="red")
```

![](class18_files/figure-commonmark/unnamed-chunk-2-1.png)

# The CMI_PB project

The goal of the [](http) is to track and make freely avaible ))

``` r
library(jsonlite)
subject <- read_json("https://www.cmi-pb.org/api/subject", simplifyVector = TRUE) 
head(subject)
```

      subject_id infancy_vac biological_sex              ethnicity  race
    1          1          wP         Female Not Hispanic or Latino White
    2          2          wP         Female Not Hispanic or Latino White
    3          3          wP         Female                Unknown White
    4          4          wP           Male Not Hispanic or Latino Asian
    5          5          wP           Male Not Hispanic or Latino Asian
    6          6          wP         Female Not Hispanic or Latino White
      year_of_birth date_of_boost      dataset
    1    1986-01-01    2016-09-12 2020_dataset
    2    1968-01-01    2019-01-28 2020_dataset
    3    1983-01-01    2016-10-10 2020_dataset
    4    1988-01-01    2016-08-29 2020_dataset
    5    1991-01-01    2016-08-29 2020_dataset
    6    1988-01-01    2016-10-10 2020_dataset

> *Q2.* Using the ggplot geom_vline() function add lines to your
> previous plot for the 1948 introduction of the wP vaccine (DTP) and
> the 1992 switch to aP vaccine (DTaP), along with the roll-out of
> “booster shots” in 2005 (Tdap). See example in the hint below. What do
> you notice?

``` r
ggplot(cdc) +
aes(x = Year, y = Cases) +
geom_line() +
geom_vline(xintercept = 1946, col = "blue") +
geom_vline(xintercept = 1992, col = "red") +
geom_vline(xintercept = 2005, col = "purple") +
labs(x = "Year", y = "Reported cases") +
theme_bw()
```

![](class18_files/figure-commonmark/unnamed-chunk-4-1.png)

> *Q3.* Describe what happened after the introduction of the aP vaccine?
> Do you have a possible explanation for the observed trend?

After the aP vaccine was introduced, pertussis cases increased again
over time, with several outbreaks. One possible explanation is that
protection from the aP vaccine decreases over time, leaving people more
susceptible as they get older. The case-number plot alone cannot show
that the vaccine switch caused the increase.

> *Q4.* How many aP and wP infancy vaccinated subjects are in the
> dataset?

``` r
table(subject$infancy_vac)
```

    aP wP 
    87 85 

> *Q5.* How many Male and Female subjects/patients (“subjects”) are in
> the dataset?

``` r
nrow(subject)
```

    [1] 172

``` r
table(subject$biological_sex)
```

    Female   Male 
       112     60 

There are 112 female subjects and 60 male subjects.

> *Q6.* What is the breakdown of race and biological sex (e.g. number of
> Asian females, White males etc…)?

``` r
table(subject$infancy_vac)
```

    aP wP 
    87 85 

> *Q.* What about biological_sex breakdown?

``` r
table(subject$biological_sex)
```

    Female   Male 
       112     60 

> *Q.* What about race and biological_sex breakdwon?

``` r
table(subject$race, subject$biological_sex)
```

                                               
                                                Female Male
      American Indian/Alaska Native                  0    1
      Asian                                         32   12
      Black or African American                      2    3
      More Than One Race                            15    4
      Native Hawaiian or Other Pacific Islander      1    1
      Unknown or Not Reported                       14    7
      White                                         48   32

> *Q10.*

``` r
specimen <- read_json("http://cmi-pb.org/api/v5_1/specimen", simplifyVector = TRUE) 
head(specimen)
```

      specimen_id subject_id actual_day_relative_to_boost
    1           1          1                           -3
    2           2          1                            1
    3           3          1                            3
    4           4          1                            7
    5           5          1                           11
    6           6          1                           32
      planned_day_relative_to_boost specimen_type visit
    1                             0         Blood     1
    2                             1         Blood     2
    3                             3         Blood     3
    4                             7         Blood     4
    5                            14         Blood     5
    6                            30         Blood     6

We need to “join” or merge/link these two table to have the \_\_\_ need
about the specimens collected and who they are from:

``` r
library(dplyr)
meta <- inner_join(subject, specimen)
```

    Joining with `by = join_by(subject_id)`

``` r
head(meta)
```

      subject_id infancy_vac biological_sex              ethnicity  race
    1          1          wP         Female Not Hispanic or Latino White
    2          1          wP         Female Not Hispanic or Latino White
    3          1          wP         Female Not Hispanic or Latino White
    4          1          wP         Female Not Hispanic or Latino White
    5          1          wP         Female Not Hispanic or Latino White
    6          1          wP         Female Not Hispanic or Latino White
      year_of_birth date_of_boost      dataset specimen_id
    1    1986-01-01    2016-09-12 2020_dataset           1
    2    1986-01-01    2016-09-12 2020_dataset           2
    3    1986-01-01    2016-09-12 2020_dataset           3
    4    1986-01-01    2016-09-12 2020_dataset           4
    5    1986-01-01    2016-09-12 2020_dataset           5
    6    1986-01-01    2016-09-12 2020_dataset           6
      actual_day_relative_to_boost planned_day_relative_to_boost specimen_type
    1                           -3                             0         Blood
    2                            1                             1         Blood
    3                            3                             3         Blood
    4                            7                             7         Blood
    5                           11                            14         Blood
    6                           32                            30         Blood
      visit
    1     1
    2     2
    3     3
    4     4
    5     5
    6     6

``` r
dim(meta)
```

    [1] 1503   13

## Ab data

Read Antibody titer levels table:

``` r
titer <- read_json("https://www.cmi-pb.org/api/v5_1/plasma_ab_titer", 
                   simplifyVector = TRUE) 
head(titer)
```

      specimen_id isotype is_antigen_specific antigen        MFI MFI_normalised
    1           1     IgE               FALSE   Total 1110.21154       2.493425
    2           1     IgE               FALSE   Total 2708.91616       2.493425
    3           1     IgG                TRUE      PT   68.56614       3.736992
    4           1     IgG                TRUE     PRN  332.12718       2.602350
    5           1     IgG                TRUE     FHA 1887.12263      34.050956
    6           1     IgE                TRUE     ACT    0.10000       1.000000
       unit lower_limit_of_detection
    1 UG/ML                 2.096133
    2 IU/ML                29.170000
    3 IU/ML                 0.530000
    4 IU/ML                 6.205949
    5 IU/ML                 4.679535
    6 IU/ML                 2.816431

One more “join” to merge these data with all the metadata \_\_ and
specimens: \>*Q11.* Now using the same procedure join meta with titer
data so we can further analyze this data in terms of time of visit
aP/wP, male/female etc.

``` r
abdata <- inner_join(titer, meta)
```

    Joining with `by = join_by(specimen_id)`

``` r
dim(abdata)
```

    [1] 61956    20

``` r
head(abdata)
```

      specimen_id isotype is_antigen_specific antigen        MFI MFI_normalised
    1           1     IgE               FALSE   Total 1110.21154       2.493425
    2           1     IgE               FALSE   Total 2708.91616       2.493425
    3           1     IgG                TRUE      PT   68.56614       3.736992
    4           1     IgG                TRUE     PRN  332.12718       2.602350
    5           1     IgG                TRUE     FHA 1887.12263      34.050956
    6           1     IgE                TRUE     ACT    0.10000       1.000000
       unit lower_limit_of_detection subject_id infancy_vac biological_sex
    1 UG/ML                 2.096133          1          wP         Female
    2 IU/ML                29.170000          1          wP         Female
    3 IU/ML                 0.530000          1          wP         Female
    4 IU/ML                 6.205949          1          wP         Female
    5 IU/ML                 4.679535          1          wP         Female
    6 IU/ML                 2.816431          1          wP         Female
                   ethnicity  race year_of_birth date_of_boost      dataset
    1 Not Hispanic or Latino White    1986-01-01    2016-09-12 2020_dataset
    2 Not Hispanic or Latino White    1986-01-01    2016-09-12 2020_dataset
    3 Not Hispanic or Latino White    1986-01-01    2016-09-12 2020_dataset
    4 Not Hispanic or Latino White    1986-01-01    2016-09-12 2020_dataset
    5 Not Hispanic or Latino White    1986-01-01    2016-09-12 2020_dataset
    6 Not Hispanic or Latino White    1986-01-01    2016-09-12 2020_dataset
      actual_day_relative_to_boost planned_day_relative_to_boost specimen_type
    1                           -3                             0         Blood
    2                           -3                             0         Blood
    3                           -3                             0         Blood
    4                           -3                             0         Blood
    5                           -3                             0         Blood
    6                           -3                             0         Blood
      visit
    1     1
    2     1
    3     1
    4     1
    5     1
    6     1

> *Q12.* How many specimens (i.e. entries in abdata) do we have for each
> isotype? TipHint

``` r
table(abdata$isotype)
```

      IgE   IgG  IgG1  IgG2  IgG3  IgG4 
     6698  7265 11993 12000 12000 12000 

## Examine IgG Ab titer levels

We can use **dplyr** and the `filter()` function to focus on IgG only:

``` r
igg <- abdata |>
  filter(isotype == "IgG")
```

``` r
ggplot(igg) + 
  aes(MFI_normalised, antigen, col=infancy_vac) +
  geom_boxplot()
```

![](class18_files/figure-commonmark/unnamed-chunk-18-1.png)

> *Q13* Complete the following code to make a summary boxplot of Ab
> titer levels (MFI) for all antigens:

``` r
ggplot(igg) +
  aes(MFI_normalised, antigen) +
  geom_boxplot() + 
    xlim(0,75) +
  facet_wrap(vars(visit), nrow=2)
```

    Warning: Removed 5 rows containing non-finite outside the scale range
    (`stat_boxplot()`).

![](class18_files/figure-commonmark/unnamed-chunk-19-1.png)

> *Q14.* What antigens show differences in the level of IgG antibody
> titers recognizing them over time? Why these and not others?

FIM2/3, PT, PRN, FHA are the antigens that show differences as we can
see them develop or change over time. We can attempt to examine
differences between wP and aP. In some of the later visits, there isn’t
much going on.

``` r
ggplot(igg) +
  aes(MFI_normalised, antigen, col=infancy_vac ) +
  geom_boxplot(show.legend = FALSE) + 
  facet_wrap(vars(visit), nrow=2) +
  xlim(0,75) +
  theme_bw()
```

    Warning: Removed 5 rows containing non-finite outside the scale range
    (`stat_boxplot()`).

![](class18_files/figure-commonmark/unnamed-chunk-20-1.png)

``` r
igg |> 
  filter(visit < 9) |>
  ggplot() +
      aes(MFI_normalised, antigen, col=infancy_vac ) +
      geom_boxplot(show.legend = FALSE) + 
      facet_wrap(vars(visit), nrow=2) +
      xlim(0,75)
```

    Warning: Removed 5 rows containing non-finite outside the scale range
    (`stat_boxplot()`).

![](class18_files/figure-commonmark/unnamed-chunk-21-1.png)

There is not a clear difference in Ab responses between wP and aP primed
individuals. It is the same key antigen levels that are changing over
time…

> *Q15.* Filter to pull out only two specific antigens for analysis and
> create a boxplot for each. You can chose any you like. Below I picked
> a “control” antigen (“OVA”, that is not in our vaccines) and a clear
> antigen of interest (“FIM2/3”, one of the key virulence factors
> produced by the bacterium B. pertussis).

``` r
igg |>
  filter(antigen %in% c("FIM2/3", "OVA")) |>
  filter(visit %in% 1:8) |>
  ggplot() +
  aes(x = MFI_normalised,
      y = antigen,
      col = infancy_vac) +
  geom_boxplot(show.legend = TRUE) +
  facet_wrap(vars(visit), nrow = 2) +
  theme_bw()
```

![](class18_files/figure-commonmark/unnamed-chunk-22-1.png)

# skip 7, 8

> *Q16.* What do you notice about these two antigens time courses? What
> other antigens follow this trend of FIM2/3 and why?

FIM2/3 antibody levels increase after the booster and then decline at
later visits, while OVA levels remain relatively stable. PT, PRN, and
FHA also show changes after vaccination. These antigens are included in
pertussis vaccines, so the booster stimulates an immune response against
them. OVA is not included in the vaccine, so we would not expect the
same response.

> *Q17.* Do you see any clear difference in aP vs. wP responses?

There is no clear, consistent difference between the aP and wP groups in
these plots. Both groups respond to the same antigens, and their
antibody levels overlap across visits. These plots alone do not tell us
whether any differences are statistically significant.

``` r
abdata |>
  filter(dataset == "2021_dataset",
         isotype == "IgG",
         antigen == "PT") |>
  ggplot() +
  aes(x = planned_day_relative_to_boost,
      y = MFI_normalised,
      col = infancy_vac,
      group = subject_id) +
  geom_point() +
  geom_line() +
  geom_vline(xintercept = c(0, 14), linetype = "dashed") +
  labs(title = "2021 dataset IgG PT",
       x = "Days relative to booster",
       y = "Normalized antibody level") +
  theme_bw()
```

![](class18_files/figure-commonmark/unnamed-chunk-23-1.png)

> *Q18.* Make a plot of the time course of gene expression for IGHG1
> gene (i.e. a plot of visit vs. tpm).

``` r
url <- paste0(
  "https://www.cmi-pb.org/api/v2/rnaseq?",
  "versioned_ensembl_gene_id=eq.ENSG00000211896.7"
)

rna <- read_json(url, simplifyVector = TRUE)

ssrna <- inner_join(rna, meta, by = "specimen_id")
```

Across the visits:

``` r
ggplot(ssrna) +
  aes(x = visit,
      y = tpm,
      group = subject_id,
      col = infancy_vac) +
  geom_point() +
  geom_line(alpha = 0.2) +
  labs(x = "Visit",
       y = "IGHG1 expression (TPM)") +
  theme_bw()
```

![](class18_files/figure-commonmark/unnamed-chunk-25-1.png)

> *Q19.:* Change your last plot to use x axis of
> planned_day_relative_to_boost and filter to include only days less
> than 100. What do you notice about the expression of this gene
> (i.e. when is it at it’s maximum level)?

``` r
ssrna |>
  filter(planned_day_relative_to_boost < 100) |>
  ggplot() +
  aes(x = planned_day_relative_to_boost,
      y = tpm,
      group = subject_id,
      col = infancy_vac) +
  geom_point() +
  geom_line(alpha = 0.2) +
  labs(x = "Days relative to booster",
       y = "IGHG1 expression (TPM)") +
  theme_bw()
```

![](class18_files/figure-commonmark/unnamed-chunk-26-1.png)

IGHG1 expression increases after the booster and appears highest around
day 7. Expression then decreases at later time points, although the
response varies between individuals.

> *Q20.* Does this pattern in time match the trend of antibody titer
> data? If not, why not? What peaks first gene expression or antibody
> levels?

Gene expression peaks before antibody levels. This makes sense because
cells first increase expression of genes involved in antibody
production, and the antibodies then accumulate in the blood. However,
IGHG1 expression reflects IgG1 production more broadly, while the
antibody plot measures IgG recognizing PT specifically, so the two
measurements are not exactly equivalent.
