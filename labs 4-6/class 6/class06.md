# class06
Architha Dhavala (TSN: 200330036)

## Background

All functions in R have at least 3 things: - a *name* (we pick that and
use it to call the funciton) - input *arguments* (one or more comma
seperated inputs that go inside the brackets when we call the
function) - the *body* (the lines of R code that do the work of the
function)

## A first function

Here we will create a function `add()` to add numbers together.

> **Q1a.** Your first version of the function should add two input
> numbers together. For example, add(4,7) should return 11. \[1pt.\]

``` r
add <- function(x,y = 0) {
  x + y
}
```

Let’s test our new function.

``` r
add(1,100)
```

    [1] 101

``` r
add <- function (x, y = 0, z = 0){
  x + y + z
}
```

``` r
add(10, 10, 100)
```

    [1] 120

> **Q1b.** For you second version, adapt your first function so it can
> take a single input vector or two inputs as before. For example,
> add(4, 7) and add( c(4,7,10) ). \[1 pt\]

``` r
add <- function(x,y = 0) {
  sum(x,y) 
}
```

``` r
add(c(4,7,10))
```

    [1] 21

> **Q1c** Finally, on your own (outside of class) create a third version
> of your function that can add any number of inputs that the user
> provides. For example, add(1, 2, 3, -4) should return 2. Hint: explore
> the … (dots) argument or the base R function sum(). \[2 pts

For Homework! \## A generate DNA function Write a function
generate_dna() that returns a random DNA sequence of a length specified
by the user. \> **Q2a** Your first version should return a multi-element
vector of single character nucleotides. For example generate_dna(6)
might return “A”, “T”, “T”, “G”, “A”, “C”. \[1 pt\]

Useful base R functions that you may (or may not) find useful for this
lab include: `sample()`, `paste()`, `paste0()`, `if()`, `for()`,
`sapply()`, `nchar()`, and `cat().` Remember you can look up the help
page for any function by prefixing it with a question mark
(e.g. ?sample).

The `sample()` function looks useful. There are two **required
arguments** (i.e. inputs I must give that dont have a default value.)

``` r
sample( x = 1:10, size = 4)
```

    [1]  7 10  3  5

We can use this with “A”, “C”, “G” and “T” as input x to make random
nucleotide sequences:

``` r
sample(x = c("A",
             "C",
             "G",
             "T"), size=6, replace = TRUE) 
```

    [1] "G" "T" "T" "A" "A" "T"

Cool! We have a working snippet of code that does something useful! This
can serve as the “body” of our first `generate_dna()` function.

``` r
generate_dna <- function(len) {
  sample(x = c("A", "C","G", "T"), size = len, replace=TRUE)
}
```

``` r
generate_dna(6)
```

    [1] "A" "G" "G" "A" "G" "T"

> **Q2b.** Your second version should optionally be able to return
> either a multi-element vector of single character nucleotides (as
> before) or a single character string (not a vector of single letters
> but a singe vector of multiple letters). For example “AAGGCTG”. \[1
> pt\]

``` r
paste(c("A","C","A"), collapse ="")
```

    [1] "ACA"

``` r
flag<- TRUE
if(flag){
  cat("Look at me! We are here.")
}
```

    Look at me! We are here.

``` r
generate_dna <- function(len, collapse=FALSE){
  #Multi-element nucleotide vector
  s <- sample(x=c("A","C","G","T"), size=len, replace=TRUE)
  
  if(collapse){
  #Make a single element vector
  s <- paste(s, collapse="")
  cat("You picked TRUE!!!")
  }
  return(s)
}
```

``` r
generate_dna(6, collapse = T)
```

    You picked TRUE!!!

    [1] "TTAGGC"

``` r
generate_dna(6, collapse = F)
```

    [1] "A" "C" "T" "C" "T" "A"

``` r
generate_dna(6)
```

    [1] "A" "C" "T" "G" "G" "G"

> **Q2c** Finally, create a final version of your function that prints
> out a FASTA format sequence with an id line indicating the sequence
> length. For example: len9 CGAAGGCTG

``` r
generate_dna <- function(len, fasta=FALSE){
  
  #Multi-element nucleotide vector
  s <- sample(x=c("A","C","G","T"), size=len, replace=TRUE)
  
  if(fasta){
  id <- paste(">length", len, sep="")
  #Make a single element vector
  s <- paste(s, collapse="")
  #cat("You picked TRUE!!!")
  cat(id,s, sep="\n")
  }
  return(s)
}
```

``` r
x <- generate_dna(10, fasta=T)
```

    >length10
    TAGTTTCTGG

\##Write a generate_protein() function

> **Q3.** Write a function generate_protein() that returns a random
> peptide/protein sequence of a length specified by the user. For
> example generate_protein(6) might return “WQRTAG”. Your function
> should:

``` r
generate_protein <- function(n, fasta=FALSE){
  #The 20 standard amino-acids
  aa <- c("A", "R", "N", "D", "C", "E", "Q", "G", "H", "I", "L", "K", "M", "F", "P", "S",
"T", "W", "Y", "V")
  #Multi-element nucleotide vector
  s <- sample(x=aa, size=n, replace=TRUE)
  if(fasta){
  #Make a single element vector
  id <- paste(">length", n, sep="")
  s <- paste(s, collapse="")
  id <- paste(">length", n, sep="")
  s <- paste(id,s, "\n", sep = "\n")
  #cat("You picked TRUE!!!") 
  cat(s)
  }
  return(s)
}
```

## Generate random protein sequences of length 6 to 13

> **Q4.** Adapt and use your generate_protein() function to generate a
> series of random protein sequences ranging from 6 to 13 amino acids in
> length (one sequence per length). Take advantage of the base R
> function for() or sapply() so that you do not have to call
> generate_protein() eight times by hand

``` r
x <- generate_protein(6, fasta=T)
```

    >length6
    PPKAAA

``` r
x <- generate_protein(7, fasta=T)
```

    >length7
    KYGDAHY

``` r
x <- generate_protein(8, fasta=T)
```

    >length8
    KVTNHQYT

``` r
x <- generate_protein(9, fasta=T)
```

    >length9
    CEVDWMDDH

``` r
x <- generate_protein(10, fasta=T)
```

    >length10
    CGQYTRVSAT

``` r
x <- generate_protein(11, fasta=T)
```

    >length11
    ETDTVHNWNMM

``` r
x <- generate_protein(12, fasta=T)
```

    >length12
    KVDAGYKFHTRR

``` r
x <- generate_protein(13, fasta=T)
```

    >length13
    SETLMYPQHNVDA

We can do this with a `for()` loop. A `for()` loop iterates over each
element of a sequence.

``` r
for(len in 1:10){
  x <- generate_protein(len, fasta = T)
}
```

    >length1
    K

    >length2
    YD

    >length3
    TVG

    >length4
    KNVN

    >length5
    VHGFH

    >length6
    VMNTPC

    >length7
    WVHTVCV

    >length8
    CIDEIKDF

    >length9
    AESPWSLYG

    >length10
    SCCEFLRGPW

``` r
sapply(3:13, generate_protein, fasta=T)
```

    >length3
    WSS

    >length4
    RRVK

    >length5
    FTQCG

    >length6
    CWPYYP

    >length7
    QVMSCEN

    >length8
    VGEWRYEL

    >length9
    QYQVSPWIF

    >length10
    AHVFMITGKK

    >length11
    DIENPADMHQD

    >length12
    NWPTSSNGPKLL

    >length13
    YSQHMTKLSCENV

     [1] ">length3\nWSS\n\n"            ">length4\nRRVK\n\n"          
     [3] ">length5\nFTQCG\n\n"          ">length6\nCWPYYP\n\n"        
     [5] ">length7\nQVMSCEN\n\n"        ">length8\nVGEWRYEL\n\n"      
     [7] ">length9\nQYQVSPWIF\n\n"      ">length10\nAHVFMITGKK\n\n"   
     [9] ">length11\nDIENPADMHQD\n\n"   ">length12\nNWPTSSNGPKLL\n\n" 
    [11] ">length13\nYSQHMTKLSCENV\n\n"

\##BLASTp search against nr - are your peptides “unqiue in nature” ? \>
**Q5** Take your FASTA-formatted peptides from Q4 and run them as a
single BLASTp search against the Non-redundant protein sequences (nr)
database at https://blast.ncbi.nlm.nih.gov/. For this question do not
restrict the organism (leave the Organism field blank so that the full
nr database is searched).

``` r
results <- data.frame(
  "Length (aa)" = 6:13,
  "Best hit % identity" = c(100, 100, 100, 89, 90, 82, 83, 92),
  "Best hit % coverage" = c(100, 100, 100, 100, 100, 88.89, 100, 83.33),
  "Unique? (Y/N)" = c("N", "N", "N", "Y", "Y", "Y", "Y", "Y"),
  check.names = FALSE
)

knitr::kable(results, align = "c")
```

| Length (aa) | Best hit % identity | Best hit % coverage | Unique? (Y/N) |
|:-----------:|:-------------------:|:-------------------:|:-------------:|
|      6      |         100         |       100.00        |       N       |
|      7      |         100         |       100.00        |       N       |
|      8      |         100         |       100.00        |       N       |
|      9      |         89          |       100.00        |       Y       |
|     10      |         90          |       100.00        |       Y       |
|     11      |         82          |        88.89        |       Y       |
|     12      |         83          |       100.00        |       Y       |
|     13      |         92          |        83.33        |       Y       |

> 1.  9 amino acids because this was the first length without a hit
>     having both the 100% query coverage and 100% identity.
>
> 2.  There are 20 possible peptide sequences of a certain length so
>     adding one amino acid makes the number of possibilities 20 times
>     larger. The nr database contains a huge but limited collection of
>     known proteins, therefore short sequences are likely to appear by
>     chance while longer random sequences are less likely to have an
>     exact match.

## Connecting your findings to immunology (MHC class II and T-cell activation)

> **Q6.** In 3–6 sentences total and using your Q5 data and the
> reasoning from Q5b, what do you think this minimum length is and why
> might it be a bad design choice for the immune system to present very
> short peptides? \[3 pt\]

From my understanding, I would say min length of 9 amino acids because
there were not hits after there weren’t any exact matches in the
database. Short peptides do not have many sequences which could lead to
the same sequence to repeat in proteins. These short peptides will make
it more dificult to recognize the immune system and distinguish
self/non-self. The more peptides we have, the more information we get
about the protein and it’s location.
