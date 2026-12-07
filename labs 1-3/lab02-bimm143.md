# Class 2 Lab


## Page 1

Class 2 Lab∗


Sequence Alignment & Database Searching (Pt. 1)


Barry Grant


2025-12-16


INFO Instructions


Save this document to your computer and open it in a PDF viewer such as Preview (available on every mac) or Adobe Acrobat Reader (free for PC and Linux). Be sure to


add your name and UC San Diego personal identification number (PID) and email below before answering all questions in the space provided.


Student Name UCSD PID UCSD Email


**Name:** Architha Dhavala


**PID:** 200330036


**Email:** adhavala@ucsd.edu


### Learning Objectives


By the end of this lab, you will be able to:


1. Explain how dot plot parameters (window size, step size, and match stringency) affect the


visualization of sequence similarity and the trade-off between sensitivity and specificity.


2. Perform pairwise sequence alignment by hand using the Needleman-Wunsch dynamic


programming algorithm with specified scoring parameters.


3. Interpret the output of a completed scoring matrix to identify optimal alignments and


recognize when multiple optimal solutions exist.


4. Use NCBI BLAST to search protein databases for homologous sequences, applying


appropriate filters and database selections to refine results.


5. Evaluate BLAST results critically, considering E-values, percent identity, and query


coverage to assess the biological significance of reported matches.


∗http://thegrantlab.org/teaching/


1



## Page 2

### Overview:


Aligning novel sequences with previously characterized genes or proteins provides important insights into their common attributes and evolutionary origins.


In sections 1, 2 and 3 of this hands-on session we will first explore the principles and methods underlying the computational comparison and alignment of biomolecular sequences.


In section 4 we explore how these methods are used to search databases to identify homologues sequences (i.e. finding evolutionary related genes or proteins that are descended from a common ancestor).


In section 5 we highlight the detection limits of conventional BLAST. This sets the scene for introducing more sensitive (but often more time consuming) approaches including Profiles, PSI-BLAST and Hidden Markov Models (HMMs).


### Section 1: Dot Plot Parameters


Dot plots are a simple graphical approach for the visual comparison of two sequences. They have a long history (see Maizel and Lenk 1981 and references therein) and entail placing one sequence on the vertical axis of a 2D grid (or matrix) and the other on the horizontal.


In its simplest form, a dot is placed where the horizontal and vertical sequence values match. More elaborate forms use ‘sliding windows’ composed of multiple characters and a threshold value, or ‘match stringency’ for two windows to be considered as matched.


Visit our very own simple dot plot web-app (Link1 or it’s mirror Link2) and get a feel for how altering these major dot plot parameters change the displayed protein and DNA dot plots.


N.B. Note the questions listed on the web page (also found below) and add your answers in the space provided on the next page.


2



## Page 3

![Figure from page 3](lab02-bimm143_media/page_3_figure_0.png)


Figure 1: Interactive dot plot web app to explore fundamental concepts of biomolecular sequence


comparison


**Q1 Why does the DNA sequence have more dots than the protein sequence plot?**


Tip


What do you know about DNA composition vs protein composition?


**Q1:** From the central dogma itself, DNA is composed of nucleotides while proteins are composed of various combinations of these sequences which are a string of nucleotides. It makes sense for the DNA sequence to have more dots than the protein sequence plot because of it’s intricacies and to loop back several DNA sequences make up a protein. From class, the alphabet for composing DNA is larger than for protein.


3



## Page 4

**Q2 How can we increase the signal to noise ratio?**


Tip


Signal in this case means correct matches that we actually want to highlight and noise means spurious matches that we don’t want.


**Q2:** We can set the window size, the moving window step, and match stringency to 3 to test out the ratio but, we can look around different numbers to maintain the the signal to noise ratio.


**Q3 What does a ‘Match stringency’ larger than ‘Window size’ yield and why?**


**Q3:** Essentially, the window size has more coverage of the amount of nucleotides being read. In terms of Match stringency, you look into how many nucleotides you are matching. You can’t ask for more matches than the number of things you are looking at.


**Q4 What are the major weaknesses of this approach?**


Tip


Is your inner nerd happy with this approach? How would you use it to determine if a second set of sequences was more similar to each other than a first set of sequences?


**Q4:** You can’t tell much about the data, it’s a visual apporach rather than a numerical one so the conclusions you derive might not be as accurate as you might need them to be. Note* there isn’t a tool that tells you the visual approach with numerical values.


4



## Page 5

### Section 2: Needleman-Wunsch Alignment


Sequence alignment methods often use something called a ‘dynamic programming’ algorithm that can be usefully considered as an extension of the dot plot approach. Here we have two sample sequences, and we’d like to use the Needleman-Wunsch algorithm discussed in class to align them. Feel free to use the classroom white-boards and/or pen and paper and attach a photo to this PDF for gradescope.


**Q5 Using a match score of +2, a mismatch score of -1, and a gap score of -2. Fill in the table below (or use pen and paper) for the following two sequences:**


Sequence 1: ATTGC Sequence 2: AGTTC


From your completed table (see template below) what is the optimal score and corre- sponding alignment (with one sequence above the other)?


Tip


It can be hard to store the all important progress arrows in the PDF version of this document and thus you may prefer to use your own paper (or white-board) version that you can take a photo off for upload to gradescope.


Optimal Score:


**Q5A:** +4


Alignments:


**Q5B:** AGTT-C  
A-TTGC  
The gaps are called indels (insertion/deletion).


5



## Page 6

A G T T C


0


A


T


T


G


C


### Section 3: Practice makes perfect


Again use the Needleman-Wunsch algorithm discussed in class to align the following sequences:


**Q6 Using a match score of +2, a mismatch score of -1, and a gap score of -2. Fill in the table below and translate it into a alignment. What is the optimal score for this alignment? Is there one unique alignment with this score?**


Sequence 1: TATAG Sequence 2: GTTAC


Optimal Score:


**Q6A:** +1


Alignments:


**Q6B:** -T-TAC  
TTATAG


6



![Completed alignment matrix and original annotations, page 6](lab02-bimm143_media/page_6_alignment_matrix.png)


| Matrix cell | Saved value |
| --- | --- |

| 5b3 | -2 |

| 5b4 | -4 |

| 5b5 | -6 |

| 5b6 | -8 |

| 5b7 | -10 |

| c2 | -2 |

| 5c3 | +2 |

| 5c4 | 0 |

| 5c5 | -2 |

| 5c6 | -4 |

| 5c7 | -6 |

| 5d2 | -4 |

| 5d3 | 0 |

| 5d4 | +1 |

| 5d5 | +2 |

| 5d6 | 0 |

| 5d7 | -2 |

| 5e2 | -6 |

| 5e3 | -2 |

| 5e4 | -1 |

| 5e5 | +3 |

| 5e6 | +4 |

| 5e7 | +2 |

| 5f2 | -8 |

| 5f3 | -4 |

| 5f4 | 0 |

| 5f5 | +1 |

| 5f6 | +2 |

| 5f7 | +3 |

| 5g2 | -10 |

| 5g3 | -6 |

| 5g4 | -2 |

| 5g5 | -1 |

| 5g6 | 0 |

| 5g7 | +4 |


## Page 7

G T T A C


0


T


A


T


A


G


### Section 4: Finding homologous sequence


Your collaborators found a protein while working on a fly species and have asked you to see if there are any human homologs.


```text
>fly_protein
MDNHSSVPWASAASVTCLSLDAKCHSSSSSSSSKSAASSISAIPQEETQTMRHIAHTQRCLSRLTSLVAL
LLIVLPMVFSPAHSCGPGRGLGRHRARNLYPLVLKQTIPNLSEYTNSASGPLEGVIRRDSPKFKDLVPNY
NRDILFRDEEGTGADRLMSKRCKEKLNVLAYSVMNEWPGIRLLVTESWDEDYHHGQESLHYEGRAVTIAT
SDRDQSKYGMLARLAVEAGFDWVSYVSRRHIYCSVKSDSSISSHVHGCFTPESTALLESGVRKPLGELSI
GDRVLSMTANGQAVYSEVILFMDRNLEQMQNFVQLHTDGGAVLTVTPAHLVSVWQPESQKLTFVFADRIE
EKNQVLVRDVETGELRPQRVVKVGSVRSKGVVAPLTREGTIVVNSVAASCYAVINSQSLAHWGLAPMRLL
STLEAWLPAKEQLHSSPKVVSSAQQQNGIHWYANALYKVKDYVLPQSWRHD
```


**Q7 Using the default settings for NCBI BLAST, can you find any homologs for this protein in Humans?**


Tip


Try using the LIMITS and FILTERING options we covered in the last lab.


7



![Completed alignment matrix and original annotations, page 7](lab02-bimm143_media/page_7_alignment_matrix.png)


| Matrix cell | Saved value |
| --- | --- |

| 6b3 | -2 |

| 6b4 | -4 |

| 6b5 | -6 |

| 6b6 | -8 |

| 6b7 | -10 |

| 6c2 | -2 |

| 6c3 | -1 |

| 6c4 | 0 |

| 6c5 | -2 |

| 6c6 | -4 |

| 6c7 | -6 |

| 6d2 | -4 |

| 6d3 | -3 |

| 6d4 | -2 |

| 6d5 | -1 |

| 6d6 | 0 |

| 6d7 | -2 |

| 6e2 | -6 |

| 6e3 | -5 |

| 6e4 | -1 |

| 6e5 | 0 |

| 6e6 | -2 |

| 6e7 | -1 |

| 6f2 | -8 |

| 6f3 | -7 |

| 6f4 | -3 |

| 6f5 | -2 |

| 6f6 | +2 |

| 6f7 | 0 |

| 6g2 | -10 |

| 6g3 | -6 |

| 6g4 | -5 |

| 6g5 | -4 |

| 6g6 | 0 |

| 6g7 | +1 |


## Page 8

**Q7:** No, we could not find any homologs for this protein.


**Q8 Try changing the database to refseq_protein. From the results, select a few proteins and find the common name for the species. What trend do you notice as you move down the results list?**


Tip


Search google for the species name and use the taxonomy tab on your NCBI BLAST results page.


**Q8:** Top results include drosophilia mainly and it eventually moves onto other species but, the drosophilia ones have a 100% query coverage.


**Q9 Finally, try also limiting the search to only H. Sapiens. What function do these proteins have?**


Tip


You can simply type the Taxon ID 9606 in the “Organism” box.


**Q9:** Some of the functions that these proteins denote to include contribution to haptoglobin binding, and enabling heme binding, hemoglobin alpha binding, oxygen binding, and oxygen carrier activity. These proteins also contribute to peroxidase activity.


8



## Page 9

**Q10 What function do you think this protein performs for your collaborators’ organism?**


**Q10:** There are several functions for this protein, some of them include that it enables calcium ion binding, cholestrol-protein transferase activity, endopeptidase activity, patched binding, protein binding, and zinc ion binding.


OPTIONAL EXTENSION


We will revisit this problem and introduce approaches with greater sensitivity (i.e. ability to


find more remote homologues) in the next lab.


### Section 5: The limits of using BLAST for remote homologue detection


Let’s return to the HBB protein that we explored in a previous class and see if we can find distantly related myoglobin and neuroglobin using HBB as a BLAST query.


```text
>gi|4504349|ref|NP_000509.1| hemoglobin subunit beta [Homo sapiens]
MVHLTPEEKSAVTALWGKVNVDEVGGEALGRLLVVYPWTQRFFESFGDLSTPDAVMGNPKVKAHGKKVLG
AFSDGLAHLDNLKGTFATLSELHCDKLHVDPENFRLLGNVLVCVLAHHFGKEFTPPVQAAYQKVVAGVAN
ALAHKYH
```


After selecting blastp and entering the sequence, be sure to change the search database to “refseq-protein” and restrict our search organism to only humans (taxid: 9606). This will


help focus our results to highlight distant homologs in humans.


**Q11 What homologs did you find with this simple blastp search? Note their percent identities, coverage and E-values.**


9



## Page 10

Now we could try changing the Algorithm parameters on the submission page to increase the number of hits reported. To do this you can click on the Edit and Resubmit link at the top left of your results page.


**Q12 Try increasing the Expect threshold for your blasts search (e.g. to 2000). What new hits were reported? What about their alignment statistics? Do you trust these matches? Did you find myoglobin?**


**Q13: What one part of this exercise or associated lecture material is still confusing? If appropriate please also indicate the question number from this document and answer the question in the following anonymous form: Muddy_Point_Assesment_Form Your comments will let us know which material needs to be further clarified and will help us gain stronger control of the material in this course. Thank you!**


### Discussion


Many useful ‘rules of thumb’ are expressed in terms of percent identity. If two proteins have more than 45% identical residues in their optimal alignment they typically have very similar structures and are likely to have a similar function. If two proteins have more than 25% identical residues (but less than 45% identity), they are likely to have a similar general folding pattern. Note that we will expand on the basis of this important sequence > structure > function relationship in the next lab where we also explore the detection limits of standard BLAST searches for identifying remote homologs.


10



## Page 11

Observations of a lower degree of sequence similarity cannot however rule out homology. Our very own late Russ Doolittle defined the region between 18-25% sequence identity as the “twilight zone” in which the suggestion of homology is tantalizing but dangerous. Below the


twilight zone is a region where pairwise sequence alignments tell us very little - sometimes called the “midnight zone”.


Our next class will introduce more advanced topics including profile and structure based approaches that can delve deeper into these important, but often hard to detect, sequence- structure-function relationships.


11

