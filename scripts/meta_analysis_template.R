#!/usr/bin/env Rscript
# =============================================================================
# Meta-Analysis Template Script
# Based on Cochrane Handbook and best practices
# Packages: meta, metafor, robvis
# =============================================================================

# --- 1. Setup ----------------------------------------------------------------
# install.packages(c("meta", "metafor", "robvis", "dmetar", "esc", "readxl"))

library(meta)
library(metafor)
library(readxl)

# --- 2. Load Data ------------------------------------------------------------
# Modify path and sheet name as needed
# dat <- read_excel("data_extraction.xlsx", sheet = "Outcomes")

# Example data for binary outcome (RR)
dat_bin <- data.frame(
  study = c("Study A 2020", "Study B 2021", "Study C 2022",
            "Study D 2023", "Study E 2023"),
  events_int = c(15, 22, 8, 30, 12),
  n_int       = c(100, 150, 50, 200, 80),
  events_ctrl = c(25, 30, 15, 45, 18),
  n_ctrl      = c(100, 150, 50, 200, 80)
)

# Example data for continuous outcome (MD)
dat_cont <- data.frame(
  study     = c("Study A 2020", "Study B 2021", "Study C 2022",
                "Study D 2023", "Study E 2023"),
  mean_int  = c(12.3, 14.1, 10.5, 13.8, 11.2),
  sd_int    = c(3.2, 4.0, 2.8, 3.5, 3.0),
  n_int     = c(100, 150, 50, 200, 80),
  mean_ctrl = c(15.1, 16.5, 13.2, 16.0, 14.0),
  sd_ctrl   = c(3.5, 4.2, 3.0, 3.8, 3.2),
  n_ctrl    = c(100, 150, 50, 200, 80)
)

# --- 3. Meta-Analysis: Binary Outcome ----------------------------------------
ma_bin <- metabin(
  event.e  = events_int,
  n.e      = n_int,
  event.c  = events_ctrl,
  n.c      = n_ctrl,
  studlab  = study,
  data     = dat_bin,
  sm       = "RR",         # "RR", "OR", or "RD"
  method   = "MH",         # Mantel-Haenszel
  random   = TRUE,
  fixed    = TRUE,
  method.tau = "DL",       # DerSimonian-Laird
  hakn     = TRUE,         # Hartung-Knapp adjustment
  title    = "Primary Outcome: Event Rate"
)

# Forest plot
png("forest_binary.png", width = 12, height = 6, units = "in", res = 300)
forest(ma_bin,
       sortvar    = TE,
       prediction = TRUE,
       print.tau2  = TRUE,
       print.I2    = TRUE,
       print.pval.Q = TRUE,
       leftcols   = c("studlab", "event.e", "n.e", "event.c", "n.c"),
       leftlabs   = c("Study", "Events", "Total", "Events", "Total"),
       rightcols  = c("effect", "ci"),
       rightlabs  = c("RR", "95% CI"),
       col.diamond = "steelblue",
       xlab = "Risk Ratio (favours intervention < 1 < favours control)")
dev.off()

# --- 4. Meta-Analysis: Continuous Outcome ------------------------------------
ma_cont <- metacont(
  n.e     = n_int,
  mean.e  = mean_int,
  sd.e    = sd_int,
  n.c     = n_ctrl,
  mean.c  = mean_ctrl,
  sd.c    = sd_ctrl,
  studlab = study,
  data    = dat_cont,
  sm      = "MD",          # "MD" or "SMD"
  random  = TRUE,
  fixed   = TRUE,
  method.smd = "Hedges",   # For SMD: Hedges' g
  method.tau = "REML",
  hakn    = TRUE,
  title   = "Secondary Outcome: Continuous Score"
)

# Forest plot
png("forest_continuous.png", width = 12, height = 6, units = "in", res = 300)
forest(ma_cont,
       sortvar    = TE,
       prediction = TRUE,
       print.tau2  = TRUE,
       print.I2    = TRUE,
       print.pval.Q = TRUE,
       leftcols   = c("studlab", "n.e", "n.c"),
       leftlabs   = c("Study", "N (Int)", "N (Ctrl)"),
       rightcols  = c("effect", "ci"),
       rightlabs  = c("MD", "95% CI"),
       col.diamond = "steelblue",
       xlab = "Mean Difference (favours intervention < 0)")
dev.off()

# --- 5. Heterogeneity Summary ------------------------------------------------
cat("\n=== Binary Outcome Heterogeneity ===\n")
cat(sprintf("I² = %.1f%% [95%% CI: %.1f–%.1f%%]\n",
            ma_bin$I2 * 100, ma_bin$lower.I2 * 100, ma_bin$upper.I2 * 100))
cat(sprintf("τ² = %.4f\n", ma_bin$tau2))
cat(sprintf("Q = %.2f, df = %d, p = %.4f\n",
            ma_bin$Q, ma_bin$df.Q, ma_bin$pval.Q))

cat("\n=== Continuous Outcome Heterogeneity ===\n")
cat(sprintf("I² = %.1f%%\n", ma_cont$I2 * 100))
cat(sprintf("τ² = %.4f\n", ma_cont$tau2))
cat(sprintf("Q = %.2f, df = %d, p = %.4f\n",
            ma_cont$Q, ma_cont$df.Q, ma_cont$pval.Q))

# --- 6. Sensitivity Analyses --------------------------------------------------
# Leave-one-out
cat("\n=== Leave-One-Out (Binary) ===\n")
loo_bin <- metainf(ma_bin, pooled = "random")
print(loo_bin)

# --- 7. Publication Bias (if ≥10 studies) ------------------------------------
# Funnel plot
png("funnel_binary.png", width = 8, height = 6, units = "in", res = 300)
funnel(ma_bin,
       xlab  = "Risk Ratio (log scale)",
       studlab = TRUE,
       col   = "steelblue",
       pch   = 19)
dev.off()

# Egger's test (continuous outcomes) / Peters' test (binary outcomes)
if (ma_bin$k >= 10) {
  cat("\n=== Egger's Test (Binary) ===\n")
  print(metabias(ma_bin, method.bias = "Egger"))

  # Trim-and-fill
  cat("\n=== Trim and Fill ===\n")
  tf <- trimfill(ma_bin)
  print(tf)
  png("funnel_trimfill.png", width = 8, height = 6, units = "in", res = 300)
  funnel(tf, xlab = "Risk Ratio (log scale)")
  dev.off()
} else {
  cat("\nNote: <10 studies — publication bias tests not recommended.\n")
}

# --- 8. Subgroup Analysis ----------------------------------------------------
# Example: subgroup by study design
# dat_bin$design <- c("RCT", "RCT", "Cohort", "RCT", "Cohort")
# ma_sub <- update(ma_bin, subgroup = design, print.subgroup.name = TRUE)
# forest(ma_sub)

# --- 9. Risk of Bias Visualization -------------------------------------------
# library(robvis)
#
# rob_data <- data.frame(
#   Study   = dat_bin$study,
#   D1      = c("Low", "Low", "Some concerns", "Low", "High"),
#   D2      = c("Low", "Some concerns", "Low", "Low", "Low"),
#   D3      = c("Low", "Low", "Low", "Low", "Low"),
#   D4      = c("Low", "Some concerns", "High", "Low", "Some concerns"),
#   D5      = c("Low", "Low", "Low", "Some concerns", "Low"),
#   Overall = c("Low", "Some concerns", "High", "Some concerns", "High")
# )
#
# png("rob_traffic_light.png", width = 10, height = 5, units = "in", res = 300)
# rob_traffic_light(rob_data, tool = "ROB2")
# dev.off()
#
# png("rob_summary.png", width = 8, height = 4, units = "in", res = 300)
# rob_summary(rob_data, tool = "ROB2")
# dev.off()

cat("\n=== Analysis complete ===\n")
