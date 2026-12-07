# class11: AlphaFold analysis
Architha Dhavala (TSS:200330036)

## Background

## HIV-Pr Monomer

``` r
pdb_files <- list.files(path="HIV_monomer_94b5b_0",
                        full.names = TRUE,
                        pattern = ".pdb")
```

``` r
library(bio3d)
```

``` r
pdbs <- pdbaln(pdb_files, fit = TRUE, exefile ="msa")
```

    Reading PDB files:
    HIV_monomer_94b5b_0/HIV_monomer_94b5b_0_unrelaxed_rank_001_alphafold2_ptm_model_4_seed_000.pdb
    HIV_monomer_94b5b_0/HIV_monomer_94b5b_0_unrelaxed_rank_002_alphafold2_ptm_model_5_seed_000.pdb
    HIV_monomer_94b5b_0/HIV_monomer_94b5b_0_unrelaxed_rank_003_alphafold2_ptm_model_3_seed_000.pdb
    HIV_monomer_94b5b_0/HIV_monomer_94b5b_0_unrelaxed_rank_004_alphafold2_ptm_model_1_seed_000.pdb
    HIV_monomer_94b5b_0/HIV_monomer_94b5b_0_unrelaxed_rank_005_alphafold2_ptm_model_2_seed_000.pdb
    .....

    Extracting sequences

    pdb/seq: 1   name: HIV_monomer_94b5b_0/HIV_monomer_94b5b_0_unrelaxed_rank_001_alphafold2_ptm_model_4_seed_000.pdb 
    pdb/seq: 2   name: HIV_monomer_94b5b_0/HIV_monomer_94b5b_0_unrelaxed_rank_002_alphafold2_ptm_model_5_seed_000.pdb 
    pdb/seq: 3   name: HIV_monomer_94b5b_0/HIV_monomer_94b5b_0_unrelaxed_rank_003_alphafold2_ptm_model_3_seed_000.pdb 
    pdb/seq: 4   name: HIV_monomer_94b5b_0/HIV_monomer_94b5b_0_unrelaxed_rank_004_alphafold2_ptm_model_1_seed_000.pdb 
    pdb/seq: 5   name: HIV_monomer_94b5b_0/HIV_monomer_94b5b_0_unrelaxed_rank_005_alphafold2_ptm_model_2_seed_000.pdb 

``` r
pdbs
```

                                   1        .         .         .         .         50 
    [Truncated_Name:1]HIV_monome   PQITLWQRPLVTIKIGGQLKEALLDTGADDTVLEEMSLPGRWKPKMIGGI
    [Truncated_Name:2]HIV_monome   PQITLWQRPLVTIKIGGQLKEALLDTGADDTVLEEMSLPGRWKPKMIGGI
    [Truncated_Name:3]HIV_monome   PQITLWQRPLVTIKIGGQLKEALLDTGADDTVLEEMSLPGRWKPKMIGGI
    [Truncated_Name:4]HIV_monome   PQITLWQRPLVTIKIGGQLKEALLDTGADDTVLEEMSLPGRWKPKMIGGI
    [Truncated_Name:5]HIV_monome   PQITLWQRPLVTIKIGGQLKEALLDTGADDTVLEEMSLPGRWKPKMIGGI
                                   ************************************************** 
                                   1        .         .         .         .         50 

                                  51        .         .         .         .        99 
    [Truncated_Name:1]HIV_monome   GGFIKVRQYDQILIEICGHKAIGTVLVGPTPVNIIGRNLLTQIGCTLNF
    [Truncated_Name:2]HIV_monome   GGFIKVRQYDQILIEICGHKAIGTVLVGPTPVNIIGRNLLTQIGCTLNF
    [Truncated_Name:3]HIV_monome   GGFIKVRQYDQILIEICGHKAIGTVLVGPTPVNIIGRNLLTQIGCTLNF
    [Truncated_Name:4]HIV_monome   GGFIKVRQYDQILIEICGHKAIGTVLVGPTPVNIIGRNLLTQIGCTLNF
    [Truncated_Name:5]HIV_monome   GGFIKVRQYDQILIEICGHKAIGTVLVGPTPVNIIGRNLLTQIGCTLNF
                                   ************************************************* 
                                  51        .         .         .         .        99 

    Call:
      pdbaln(files = pdb_files, fit = TRUE, exefile = "msa")

    Class:
      pdbs, fasta

    Alignment dimensions:
      5 sequence rows; 99 position columns (99 non-gap, 0 gap) 

    + attr: xyz, resno, b, chain, id, ali, resid, sse, call

### RMSD

``` r
rd <- rmsd(pdbs, fit=T)
```

    Warning in rmsd(pdbs, fit = T): No indices provided, using the 99 non NA positions

``` r
library(pheatmap)

colnames(rd) <- paste0("m",1:5)
rownames(rd) <- paste0("m",1:5)
pheatmap(rd)
```

![](class11_files/figure-commonmark/unnamed-chunk-5-1.png)

``` r
# Read a reference PDB structure
pdb <- read.pdb("1hsg")
```

      Note: Accessing on-line PDB file

## 2. HIV-PR Dimer

### RMSD

### RMSF

``` r
rf <- rmsf(pdbs$xyz)
plot.bio3d(rf)
```

![](class11_files/figure-commonmark/unnamed-chunk-7-1.png)

### Residue Conservation

Read the AF MSA

``` r
aln_file <- list.files(path="HIV_monomer_94b5b_0",
                       pattern=".a3m$",
                        full.names = TRUE)
aln_file
```

    [1] "HIV_monomer_94b5b_0/HIV_monomer_94b5b_0.a3m"

we can score residue conservation in the alignment with the conserv()

``` r
aln <- read.fasta(aln_file[1], to.upper=TRUE)
```

    [1] " ** Duplicated sequence id's: 101 **"

Plot the conservation result

``` r
sim <- conserv(aln)
plot(sim, typ ="h")
```

![](class11_files/figure-commonmark/unnamed-chunk-10-1.png)

``` r
con <- consensus(aln, cutoff = 0.9)
con$seq
```

      [1] "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-"
     [19] "-" "-" "-" "-" "-" "-" "D" "T" "G" "A" "-" "-" "-" "-" "-" "-" "-" "-"
     [37] "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-"
     [55] "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-"
     [73] "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-"
     [91] "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-"
    [109] "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-" "-"
    [127] "-" "-" "-" "-" "-" "-"

``` r
m1.pdb <- read.pdb(pdb_files[1])
occ <- vec2resno(sim[1:99], m1.pdb$atom$resno)
write.pdb(m1.pdb, o=occ, file="m1_conserv.pdb")
```

### AF scores (pLDDT & PAE score plots)

The pLDDT scores are stored in the PDB models “B-factor” col and in a
seperate JSON format file int he results directory. We can use either:

``` r
m1.pdb$atom$b
```

      [1] 90.75 90.75 90.75 90.75 90.75 90.75 90.75 93.12 93.12 93.12 93.12 93.12
     [13] 93.12 93.12 93.12 93.12 91.19 91.19 91.19 91.19 91.19 91.19 91.19 91.19
     [25] 91.94 91.94 91.94 91.94 91.94 91.94 91.94 93.00 93.00 93.00 93.00 93.00
     [37] 93.00 93.00 93.00 92.94 92.94 92.94 92.94 92.94 92.94 92.94 92.94 92.94
     [49] 92.94 92.94 92.94 92.94 92.94 91.62 91.62 91.62 91.62 91.62 91.62 91.62
     [61] 91.62 91.62 94.75 94.75 94.75 94.75 94.75 94.75 94.75 94.75 94.75 94.75
     [73] 94.75 96.81 96.81 96.81 96.81 96.81 96.81 96.81 97.44 97.44 97.44 97.44
     [85] 97.44 97.44 97.44 97.44 97.56 97.56 97.56 97.56 97.56 97.56 97.56 98.25
     [97] 98.25 98.25 98.25 98.25 98.25 98.25 98.56 98.56 98.56 98.56 98.56 98.56
    [109] 98.56 98.56 98.56 98.56 98.56 98.56 98.56 98.56 98.56 98.56 98.56 98.31
    [121] 98.31 98.31 98.31 98.31 98.31 98.31 98.31 95.81 95.81 95.81 95.81 95.50
    [133] 95.50 95.50 95.50 97.25 97.25 97.25 97.25 97.25 97.25 97.25 97.25 97.25
    [145] 98.31 98.31 98.31 98.31 98.31 98.31 98.31 98.31 97.94 97.94 97.94 97.94
    [157] 97.94 97.94 97.94 97.94 97.94 98.31 98.31 98.31 98.31 98.31 98.31 98.31
    [169] 98.31 98.31 98.50 98.50 98.50 98.50 98.50 98.31 98.31 98.31 98.31 98.31
    [181] 98.31 98.31 98.31 98.06 98.06 98.06 98.06 98.06 98.06 98.06 98.06 97.12
    [193] 97.12 97.12 97.12 97.12 97.12 97.12 97.12 95.56 95.56 95.56 95.56 95.56
    [205] 95.56 95.56 96.50 96.50 96.50 96.50 97.94 97.94 97.94 97.94 97.94 98.06
    [217] 98.06 98.06 98.06 98.06 98.06 98.06 98.06 98.31 98.31 98.31 98.31 98.31
    [229] 98.31 98.31 98.31 98.69 98.69 98.69 98.69 98.69 98.69 98.69 98.69 98.69
    [241] 98.69 98.69 98.69 98.69 98.69 98.69 98.69 98.69 98.69 98.69 98.69 98.69
    [253] 98.69 98.00 98.00 98.00 98.00 98.00 98.00 98.00 98.00 98.00 97.06 97.06
    [265] 97.06 97.06 97.06 97.06 97.06 97.06 97.06 97.06 97.06 97.06 97.06 97.06
    [277] 97.06 97.06 97.06 95.25 95.25 95.25 95.25 95.25 95.25 96.50 96.50 96.50
    [289] 96.50 96.50 96.50 96.50 96.50 94.00 94.00 94.00 94.00 94.00 94.00 94.00
    [301] 93.62 93.62 93.62 93.62 96.69 96.69 96.69 96.69 96.69 96.69 96.69 96.69
    [313] 96.69 96.69 96.69 98.44 98.44 98.44 98.44 98.44 98.44 98.44 98.44 98.44
    [325] 98.44 98.44 98.44 98.44 98.44 98.38 98.38 98.38 98.38 98.38 98.38 98.38
    [337] 98.38 98.38 98.44 98.44 98.44 98.44 98.44 98.44 98.44 98.38 98.38 98.38
    [349] 98.38 98.38 98.38 98.38 98.38 98.38 98.06 98.06 98.06 98.06 98.06 98.06
    [361] 98.06 98.06 97.94 97.94 97.94 97.94 97.94 97.94 97.94 97.94 97.25 97.25
    [373] 97.25 97.25 94.62 94.62 94.62 94.62 93.38 93.38 93.38 93.38 93.38 93.38
    [385] 93.38 93.38 91.38 91.38 91.38 91.38 96.50 96.50 96.50 96.50 97.56 97.56
    [397] 97.56 97.56 97.56 97.56 97.56 97.56 97.56 97.56 97.56 97.81 97.81 97.81
    [409] 97.81 97.81 97.81 97.81 97.81 98.19 98.19 98.19 98.19 98.19 98.19 98.19
    [421] 98.19 98.19 98.62 98.62 98.62 98.62 98.62 98.62 98.62 98.69 98.69 98.69
    [433] 98.69 98.69 98.69 98.69 98.69 98.69 98.69 98.69 98.69 98.69 98.69 98.69
    [445] 98.69 98.69 98.69 98.69 98.69 98.69 98.69 98.69 98.69 98.69 98.69 98.69
    [457] 98.69 98.69 98.69 98.69 98.69 97.81 97.81 97.81 97.81 97.81 97.81 97.81
    [469] 97.81 97.31 97.31 97.31 97.31 97.31 97.31 97.31 97.31 97.31 98.06 98.06
    [481] 98.06 98.06 98.06 98.06 98.06 98.06 98.19 98.19 98.19 98.19 98.19 98.19
    [493] 98.19 98.19 98.31 98.31 98.31 98.31 98.31 98.31 98.31 98.31 98.50 98.50
    [505] 98.50 98.50 98.50 98.50 98.50 98.50 98.50 98.12 98.12 98.12 98.12 98.12
    [517] 98.12 98.12 98.12 96.00 96.00 96.00 96.00 96.00 96.00 96.56 96.56 96.56
    [529] 96.56 98.00 98.00 98.00 98.00 98.00 98.00 98.00 98.00 98.00 98.00 97.94
    [541] 97.94 97.94 97.94 97.94 97.94 97.94 97.94 97.94 98.00 98.00 98.00 98.00
    [553] 98.00 98.19 98.19 98.19 98.19 98.19 98.19 98.19 98.19 97.88 97.88 97.88
    [565] 97.88 98.44 98.44 98.44 98.44 98.44 98.44 98.44 98.62 98.62 98.62 98.62
    [577] 98.62 98.62 98.62 98.75 98.75 98.75 98.75 98.75 98.75 98.75 98.75 98.62
    [589] 98.62 98.62 98.62 98.62 98.62 98.62 98.06 98.06 98.06 98.06 97.19 97.19
    [601] 97.19 97.19 97.19 97.19 97.19 96.81 96.81 96.81 96.81 96.81 96.81 96.81
    [613] 95.62 95.62 95.62 95.62 95.62 95.62 95.62 97.00 97.00 97.00 97.00 97.00
    [625] 97.00 97.00 98.69 98.69 98.69 98.69 98.69 98.69 98.69 98.69 98.50 98.50
    [637] 98.50 98.50 98.50 98.50 98.50 98.50 98.69 98.69 98.69 98.69 98.69 98.69
    [649] 98.69 98.69 98.50 98.50 98.50 98.50 98.44 98.44 98.44 98.44 98.44 98.44
    [661] 98.44 98.44 98.44 98.44 98.44 98.38 98.38 98.38 98.38 98.38 98.38 98.38
    [673] 98.38 98.38 98.38 98.38 98.38 98.38 98.38 98.38 98.38 98.06 98.06 98.06
    [685] 98.06 98.06 98.06 98.06 98.06 97.31 97.31 97.31 97.31 97.31 97.31 97.31
    [697] 97.44 97.44 97.44 97.44 97.44 97.44 97.44 97.44 97.44 97.00 97.00 97.00
    [709] 97.00 97.00 97.00 97.00 97.00 95.81 95.81 95.81 95.81 95.19 95.19 95.19
    [721] 95.19 95.19 95.19 93.31 93.31 93.31 93.31 93.31 93.31 93.31 88.62 88.62
    [733] 88.62 88.62 88.62 88.62 88.62 88.62 91.31 91.31 91.31 91.31 91.31 91.31
    [745] 91.31 91.31 88.31 88.31 88.31 88.31 88.31 88.31 88.31 88.31 88.31 88.31
    [757] 88.31

``` r
plotb3(pdbs$b[1,], typ="l", lwd = 2)
points(pdbs$b[2,], typ="l", lwd = "blue")
```

    Warning in plot.xy(xy.coords(x, y), type = type, ...): NAs introduced by
    coercion

``` r
points(pdbs$b[3,], typ="l", lwd = "green")
```

    Warning in plot.xy(xy.coords(x, y), type = type, ...): NAs introduced by
    coercion

``` r
points(pdbs$b[4,], typ="l", lwd = "red")
```

    Warning in plot.xy(xy.coords(x, y), type = type, ...): NAs introduced by
    coercion

``` r
points(pdbs$b[5,], typ="l", lwd = "yellow")
```

    Warning in plot.xy(xy.coords(x, y), type = type, ...): NAs introduced by
    coercion

![](class11_files/figure-commonmark/unnamed-chunk-14-1.png)

## 3. My Find-A-Gene /Protein

``` r
pdb3_files <- list.files(path="my_protein",
                         full.names = T,
                         pattern = ".pdb")
pdbs3 <- pdbaln(pdb_files, fit = TRUE, exefile = "msa")
```

    Reading PDB files:
    HIV_monomer_94b5b_0/HIV_monomer_94b5b_0_unrelaxed_rank_001_alphafold2_ptm_model_4_seed_000.pdb
    HIV_monomer_94b5b_0/HIV_monomer_94b5b_0_unrelaxed_rank_002_alphafold2_ptm_model_5_seed_000.pdb
    HIV_monomer_94b5b_0/HIV_monomer_94b5b_0_unrelaxed_rank_003_alphafold2_ptm_model_3_seed_000.pdb
    HIV_monomer_94b5b_0/HIV_monomer_94b5b_0_unrelaxed_rank_004_alphafold2_ptm_model_1_seed_000.pdb
    HIV_monomer_94b5b_0/HIV_monomer_94b5b_0_unrelaxed_rank_005_alphafold2_ptm_model_2_seed_000.pdb
    .....

    Extracting sequences

    pdb/seq: 1   name: HIV_monomer_94b5b_0/HIV_monomer_94b5b_0_unrelaxed_rank_001_alphafold2_ptm_model_4_seed_000.pdb 
    pdb/seq: 2   name: HIV_monomer_94b5b_0/HIV_monomer_94b5b_0_unrelaxed_rank_002_alphafold2_ptm_model_5_seed_000.pdb 
    pdb/seq: 3   name: HIV_monomer_94b5b_0/HIV_monomer_94b5b_0_unrelaxed_rank_003_alphafold2_ptm_model_3_seed_000.pdb 
    pdb/seq: 4   name: HIV_monomer_94b5b_0/HIV_monomer_94b5b_0_unrelaxed_rank_004_alphafold2_ptm_model_1_seed_000.pdb 
    pdb/seq: 5   name: HIV_monomer_94b5b_0/HIV_monomer_94b5b_0_unrelaxed_rank_005_alphafold2_ptm_model_2_seed_000.pdb 

``` r
pdbs3
```

                                   1        .         .         .         .         50 
    [Truncated_Name:1]HIV_monome   PQITLWQRPLVTIKIGGQLKEALLDTGADDTVLEEMSLPGRWKPKMIGGI
    [Truncated_Name:2]HIV_monome   PQITLWQRPLVTIKIGGQLKEALLDTGADDTVLEEMSLPGRWKPKMIGGI
    [Truncated_Name:3]HIV_monome   PQITLWQRPLVTIKIGGQLKEALLDTGADDTVLEEMSLPGRWKPKMIGGI
    [Truncated_Name:4]HIV_monome   PQITLWQRPLVTIKIGGQLKEALLDTGADDTVLEEMSLPGRWKPKMIGGI
    [Truncated_Name:5]HIV_monome   PQITLWQRPLVTIKIGGQLKEALLDTGADDTVLEEMSLPGRWKPKMIGGI
                                   ************************************************** 
                                   1        .         .         .         .         50 

                                  51        .         .         .         .        99 
    [Truncated_Name:1]HIV_monome   GGFIKVRQYDQILIEICGHKAIGTVLVGPTPVNIIGRNLLTQIGCTLNF
    [Truncated_Name:2]HIV_monome   GGFIKVRQYDQILIEICGHKAIGTVLVGPTPVNIIGRNLLTQIGCTLNF
    [Truncated_Name:3]HIV_monome   GGFIKVRQYDQILIEICGHKAIGTVLVGPTPVNIIGRNLLTQIGCTLNF
    [Truncated_Name:4]HIV_monome   GGFIKVRQYDQILIEICGHKAIGTVLVGPTPVNIIGRNLLTQIGCTLNF
    [Truncated_Name:5]HIV_monome   GGFIKVRQYDQILIEICGHKAIGTVLVGPTPVNIIGRNLLTQIGCTLNF
                                   ************************************************* 
                                  51        .         .         .         .        99 

    Call:
      pdbaln(files = pdb_files, fit = TRUE, exefile = "msa")

    Class:
      pdbs, fasta

    Alignment dimensions:
      5 sequence rows; 99 position columns (99 non-gap, 0 gap) 

    + attr: xyz, resno, b, chain, id, ali, resid, sse, call

### RMSD

``` r
rd3 <- rmsd(pdbs3, fit = T)
```

    Warning in rmsd(pdbs3, fit = T): No indices provided, using the 99 non NA positions

``` r
colnames(rd3) <- paste0("m", 1:5)
rownames(rd3) <- paste0("m", 1:5)
pheatmap(rd3)
```

![](class11_files/figure-commonmark/unnamed-chunk-16-1.png)

### RMSF

``` r
rf3 <- rmsf(pdbs3$xyz)
plot.bio3d(rf3)
```

![](class11_files/figure-commonmark/unnamed-chunk-17-1.png)

### Residue Conservation

``` r
aln_file3 <- list.files(path="my_protein",
                        pattern=".a3m$",
                        full.names = TRUE)
aln_file3
```

    character(0)

``` r
aln3 <- bio3d::read.fasta("aln.fa", to.upper = TRUE)
```

``` r
sim3 <- conserv(aln3)
```

``` r
plot(sim3, typ="h")
```

![](class11_files/figure-commonmark/unnamed-chunk-21-1.png)

``` r
con3 <- consensus(aln3, cutoff = 0.88)
con3$seq
```

     [1] "P" "Q" "I" "T" "L" "W" "Q" "R" "P" "L" "V" "T" "I" "K" "I" "G" "G" "Q" "L"
    [20] "K" "E" "A" "L" "L" "D" "T" "G" "A" "D" "D" "T" "V" "L" "E" "E" "M" "S" "L"
    [39] "P" "G" "R" "W" "K" "P" "K" "M" "I" "G" "G" "I" "G" "G" "F" "I" "K" "V" "R"
    [58] "Q" "Y" "D" "Q" "I" "L" "I" "E" "I" "C" "G" "H" "K" "A" "I" "G" "T" "V" "L"
    [77] "V" "G" "P" "T" "P" "V" "N" "I" "I" "G" "R" "N" "L" "L" "T" "Q" "I" "G" "C"
    [96] "T" "L" "N" "F"

### AF Scores (pLDDT & PAE score plos)

``` r
bio3d::plotb3(pdbs3$b[1, ], type = "l", lwd = 2)
points(pdbs3$b[2,], typ="l", col="red")
points(pdbs3$b[3,], typ="l", col="blue")
points(pdbs3$b[4,], typ="l", col="darkgreen")
points(pdbs3$b[5,], typ="l", col="orange")
abline(v=100, col="gray")
```

![](class11_files/figure-commonmark/unnamed-chunk-23-1.png)
