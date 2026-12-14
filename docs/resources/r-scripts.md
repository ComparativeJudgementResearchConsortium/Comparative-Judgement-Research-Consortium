---
id: r-scripts
title: R Code for Analysing Decision Data
---

**R code for turning comparative judgement decisions into scores, and for checking how reliable those scores are.**

In a comparative judgement study, judges look at two objects at a time (for example, two pieces of student work) and decide which is better. The R code on this page takes those decisions and fits a Bradley-Terry model using the [BradleyTerry2 package](https://cran.r-project.org/package=BradleyTerry2). The model gives each object a score: objects that were chosen more often, especially over strong objects, get higher scores. The code then reports the scale separation reliability (SSR), and the full version also reports split-half reliability.

You need [R](https://www.r-project.org/) and, ideally, [RStudio](https://posit.co/download/rstudio-desktop/), both free. No previous experience of comparative judgement analysis is assumed. Each file starts with step-by-step instructions, and the only line you need to change is the name of your data file.

## Which data the code works with

The code is set up for decision data exported from two platforms:

- [No More Marking](https://www.nomoremarking.com), with columns `chosen` and `notChosen`.
- The [Moodle Comparative Judgement plugin](https://marketplace.moodle.com/plugins/assignsubmission_comparativejudgement), with columns `Won` and `Lost`.

Files from either platform can be used as they are exported. The code recognises the column names and ignores any other columns, such as timings.

**Data from other sources will need adapting.** This could be decisions from other software, your own experiment, or a spreadsheet you have built. The simplest way is to rename your columns to `chosen` and `notChosen`, with one row per decision. For the split-half reliability, also add a `judgeName` column saying who made each decision.

## The files

<a href="r-scripts/BTm_analysis.zip" download><strong>BTm_analysis.zip</strong></a> — the full analysis (R Markdown). Unzip it to get a folder containing `BTm_analysis.Rmd` and the two example data files. Open `BTm_analysis.Rmd` in RStudio and click *Knit* to produce a report as a web page, containing:

- a summary of the data, including how many times each object was compared
- the score for each object, with standard errors and a chart
- scale separation reliability (SSR)
- split-half reliability (SHR), worked out by splitting the judges at random into two halves 100 times (the number of splits can be changed)
- a CSV file of every object's score, for use in further analysis

The report explains each result in plain language. It also warns you if there are too few comparisons per object to give reliable scores.

<a href="r-scripts/BTm_scores_simple.R" download><strong>BTm_scores_simple.R</strong></a> — a short R script that does just two things: it works out the scores and it reports the SSR. Use it if you only need the scores, or want to see the core steps of the analysis in a few lines of code. It gives the same scores and SSR as the full version.

### Example data

Two example files let you try the code before using your own data. They are already included in `BTm_analysis.zip`. To use them with `BTm_scores_simple.R`, download them below and put them in the same folder as the script.

- <a href="r-scripts/sampleNMMdecisionData.csv" download>sampleNMMdecisionData.csv</a> — 840 decisions on 42 objects by 10 judges, in No More Marking format. These are real decisions, anonymised: judges are numbered, objects have letter codes and dates have been shifted.
- <a href="r-scripts/sampleMOODLEdecisionData.csv" download>sampleMOODLEdecisionData.csv</a> — 1,228 decisions on 115 objects by 40 judges, in Moodle plugin format. **This file is partly simulated.** Judges 1–16 made real decisions, anonymised in the same way. The decisions of judges 17–40 were generated from the scores the real decisions produce, so that the example has enough comparisons per object to give typical reliability figures.

## For more advanced users: speedyBBT

[speedyBBT](https://www.rowlandseymour.com/speedyBBT/) is an R package by CJRC co-founder Rowland Seymour, with Christine Stawitz and Heather Turner. It fits the Bradley-Terry model in a fully Bayesian way. Rather than a single score and standard error for each object, it gives a full posterior distribution, from which you can obtain credible intervals.

Its fitting method makes it fast, even with many objects and comparisons. It can include prior information about how objects are related: for example, that neighbouring areas on a map are likely to have similar scores. Further functions handle ties, comparison-specific effects and object-level covariates. It is available from CRAN with `install.packages("speedyBBT")`.

speedyBBT is aimed at users who are comfortable with Bayesian statistics. You will need to choose priors and run Markov chain Monte Carlo (MCMC) sampling, then check the output for convergence. If you are new to comparative judgement analysis, start with the code above.
