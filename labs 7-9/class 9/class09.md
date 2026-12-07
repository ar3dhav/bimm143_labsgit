<div id="quarto-document-content" class="content" role="main">

<div id="title-block-header" class="header quarto-title-block default">

<div class="quarto-title">

# class09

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

<div>

<div class="quarto-title-meta-heading">

Published

</div>

<div class="quarto-title-meta-contents">

October 27, 2026

</div>

</div>

</div>

</div>

<div id="background" class="section level2">

## Background

The [PDB database](http://www.rcsb.org/) is the main repository of
biomolecular structure information. Let’s have a look at the composition
of this database:

Visit PDB and click: Analyze -\> PDB Statistics -\> Experimental Method
\> Summary We can “scrape” data from thsi page with the **datapasta**
package that we can install from CRAN `install.packages("datapasta")`.

Then “Addins \> Paste as data.frame”

<div class="cell">

<div class="cell-output cell-output-stdout">

               Molecular.Type X-ray.▼    EM   NMR Integrative Multiple.methods
    1          Protein (only)  184731 25754 12904         365              232
    2 Protein/Oligosaccharide   10716  4037    34           8               11
    3              Protein/NA    9341  7520   288          27                8
    4     Nucleic acid (only)    3216   347  1599           3               15
    5                   Other     178    27    35           4                0
    6  Oligosaccharide (only)      11     1     6           0                1
    7                   Total  208193 37686 14866         407              267
      Neutron Other  Total
    1      86    32 224104
    2       1     0  14807
    3       0     0  17184
    4       3     1   5184
    5       0     0    244
    6       0     4     23
    7      90    37 261546

</div>

</div>

> **Q1:** What percentage of structures in the PDB are solved by X-Ray
> and Electron Microscopy.

blah blah \> **Q2:** What proportion of structures in the PDB are
protein?

blah blah

</div>

</div>
