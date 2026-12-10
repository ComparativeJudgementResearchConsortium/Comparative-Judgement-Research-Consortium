# =============================================================================
# Comparative judgement: Bradley-Terry scores and SSR (simple version)
# =============================================================================
# This script turns comparative judgement decisions into a score for each
# object, and reports the Scale Separation Reliability (SSR). For a fuller
# report (tables, charts, split-half reliability) use BTm_analysis.Rmd.
#
# HOW TO USE
# 1. Install the packages once, by running this line in the R console:
#      install.packages(c("BradleyTerry2", "qvcalc", "brglm"))
# 2. Put your CSV file in the same folder as this script.
# 3. In RStudio choose Session > Set Working Directory > To Source File Location.
# 4. CHANGE THE FILE NAME below to the name of your CSV file.
# 5. Click "Source" (top right of the script window) to run the whole script.
#
# YOUR CSV FILE needs one row per decision, with the ID of the chosen object and
# the ID of the object that was not chosen, in columns named either
#   chosen and notChosen   (as exported by No More Marking), or
#   Won and Lost           (as exported by the Moodle CJ plugin).
# Other columns are ignored.
# =============================================================================

# >>> CHANGE THIS to the name of your own CSV file <<<
data_file <- "sampleNMMdecisionData.csv"

library(BradleyTerry2)   # fits the Bradley-Terry model
library(qvcalc)          # standard errors for each object's score

# --- Read the decisions ------------------------------------------------------
raw <- read.csv(data_file, stringsAsFactors = FALSE)

# Moodle files call the columns Won and Lost; use the same names as NMM files
if (all(c("Won", "Lost") %in% names(raw))) {
  raw$chosen    <- raw$Won
  raw$notChosen <- raw$Lost
}
if (!all(c("chosen", "notChosen") %in% names(raw)))
  stop("The file needs columns named chosen and notChosen (or Won and Lost).")

# Leave out decisions marked TRUE in an 'excluded' column, if there is one
if ("excluded" %in% names(raw))
  raw <- raw[!(as.logical(toupper(trimws(raw$excluded))) %in% TRUE), ]

chosen    <- trimws(as.character(raw$chosen))
notChosen <- trimws(as.character(raw$notChosen))

# Leave out empty rows and any row where an object is compared with itself
keep      <- chosen != "" & notChosen != "" & !is.na(chosen) & !is.na(notChosen) &
             chosen != notChosen
chosen    <- chosen[keep]
notChosen <- notChosen[keep]

# Both columns must list every object, or the model fails
objects <- sort(unique(c(chosen, notChosen)))
decisions <- data.frame(player1 = factor(chosen,    levels = objects),
                        player2 = factor(notChosen, levels = objects),
                        win1 = 1, win2 = 0)   # player1 (the chosen object) always wins

cat("Decisions:", nrow(decisions), "  Objects:", length(objects), "\n")

# --- Fit the Bradley-Terry model ---------------------------------------------
# br = TRUE uses a small correction that keeps every score finite, even for an
# object that won (or lost) all of its comparisons.
model <- BTm(outcome = cbind(win1, win2), player1 = player1, player2 = player2,
             id = "object", data = decisions, br = TRUE)

# --- Scores ------------------------------------------------------------------
# Scores are shifted so they average 0: positive = above average, negative =
# below average. Each score has a standard error (SE): smaller = more precise.
abilities <- BTabilities(model)
scores <- data.frame(object = rownames(abilities),
                     score  = abilities[, "ability"] - mean(abilities[, "ability"]),
                     se     = qvcalc(abilities)$qvframe$quasiSE)
scores <- scores[order(-scores$score), ]
scores$rank <- seq_len(nrow(scores))
scores <- scores[, c("rank", "object", "score", "se")]
rownames(scores) <- NULL

# --- Scale Separation Reliability (SSR) --------------------------------------
# SSR compares how spread out the scores are with how imprecise they are.
# It runs from 0 to 1; higher is better. 0.8 or above is often treated as
# acceptable, though there is no universal cut-off.
obs_var   <- var(scores$score)        # spread of the scores
error_var <- mean(scores$se^2)        # average imprecision
ssr <- max(obs_var - error_var, 0) / obs_var

# --- Results -----------------------------------------------------------------
cat("\nTop 10 objects:\n")
print(head(scores, 10), digits = 3, row.names = FALSE)
cat(sprintf("\nSSR = %.3f\n", ssr))

# Save all the scores, e.g. my_decisions.csv -> my_decisions_scores.csv
scores_file <- sub("\\.csv$", "_scores.csv", data_file, ignore.case = TRUE)
write.csv(scores, scores_file, row.names = FALSE)
cat("All scores saved to", scores_file, "\n")
