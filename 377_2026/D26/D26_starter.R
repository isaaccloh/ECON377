## >>> GET & SAVE (details in the R guide) -------------------------
## GET, git mode  -> run in the Console:
##   download.file("https://raw.githubusercontent.com/isaaccloh/ECON377/main/377_2026/D26/D26_starter.R", "D26.R")
## GET, easy mode -> copy this file from github.com/isaaccloh/ECON377 (377_2026/D26) into a new script
## SAVE your work -> commit + push D26.R to your own econ377 repo (or upload it on github.com)
## ----------------------------------------------------------------

## ECN 377 - Day 26 STARTER  |  p-values; confidence intervals
## ------------------------------------------------------------------
## p-value = smallest alpha at which we reject H0.   Reject H0 at level alpha if p < alpha.
##   H0: beta = 0  ->  the Pr(>|t|) column (column 4).
##   H0: beta = a  ->  t = (beta-hat - a) / se,  p = 2 * (1 - pt(abs(t), df = reg$df.residual)).
## 95% CI = beta-hat +/- qt(0.975, df) * se = confint(reg, level = 0.95).
##   a inside the CI  =  fail to reject H0: beta = a (two-sided, 5%).
## Fill each ______ and ANSWER, then upload to GitHub.
## ------------------------------------------------------------------

library(wooldridge)

## ================= Part 1: p-values =========================
## ---- H0: beta = 0: read p from the table (Example 4.3) ----
data("gpa1")
reg <- lm(colGPA ~ hsGPA + ACT + skipped, data = gpa1)
s <- summary(reg)$coefficients
s
p_skipped <- ______   # p-value for skipped   (hint: s[row, column])
p_ACT <- ______       # p-value for ACT
## skipped: reject at 5%? at 1%?             ANSWER:
## ACT: reject at 5%? at 1%?                 ANSWER:

## ---- H0: beta = 1: build p by hand (Example 4.4) ----
data("campus")
reg <- lm(log(crime) ~ log(enroll), data = campus)
s <- summary(reg)$coefficients
t_enroll <- ______    # t for H0: beta = 1
p_enroll <- ______    # two-sided p-value   (hint: 2 * (1 - pt(...)))
## Reject at 5%? at 1%?                      ANSWER:

## ================= Part 2: confidence intervals =============
## ---- Example 4.5 again: hprice2 ----
data("hprice2")
reg <- lm(log(price) ~ log(nox) + log(dist) + rooms + stratio, data = hprice2)
s <- summary(reg)$coefficients
confint(reg, level = 0.95)         # KNOW THIS: one row per coefficient
lower_nox <- ______   # lower bound for log(nox) by hand   (hint: estimate - qt(0.975, df) * se)
## Is -1 inside the log(nox) CI? Reject H0: beta = -1 at 5%?   ANSWER:
## Is 0 inside? Reject H0: beta = 0 at 5%?                     ANSWER:

## ================= PROBLEMS (your turn) =========================
## (a) p = 0.03 for H0: beta = 0. Reject at 0.05? at 0.01?     ANSWER:

## beta-hat = 0.30, se = 0.10, use c = 1.96 for a 95% CI
bhat <- 0.30
se <- 0.10
c <- 1.96
lower <- ______   # (b) lower bound
upper <- ______   # (b) upper bound
## (c) Reject H0: beta = 0 at 5%?  H0: beta = 0.2?  H0: beta = 0.6?   ANSWER:
