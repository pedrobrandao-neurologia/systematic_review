# Phase 6: Data Synthesis & Meta-Analysis

## Contents
- Deciding whether to pool
- Effect measures
- Statistical models
- Forest plots
- Heterogeneity assessment
- Subgroup and sensitivity analyses
- Publication bias
- Narrative synthesis (SWiM)
- R code templates

---

## Decision: Pool or Not?

**Do NOT pool if:**
- Studies differ substantially in population, intervention, comparator, or outcome definition
- Clinical heterogeneity is too large to produce a meaningful pooled estimate
- Fewer than 2 studies report the same outcome in a comparable format

**Pool with caution if:**
- Moderate clinical heterogeneity exists → use random-effects model
- Studies use different but conceptually similar outcome instruments → use SMD

**Pool confidently if:**
- Studies are comparable in PICO elements
- Same outcome measured with same instrument
- Study designs are similar

---

## Effect Measures

### Dichotomous outcomes

| Measure | Formula | When to use |
|---|---|---|
| Risk Ratio (RR) | Risk_intervention / Risk_control | Most intuitive; preferred for common outcomes |
| Odds Ratio (OR) | Odds_intervention / Odds_control | Case-control studies; rare outcomes (OR ≈ RR when outcome is rare) |
| Risk Difference (RD) | Risk_intervention − Risk_control | When absolute effect matters clinically |

### Continuous outcomes

| Measure | When to use |
|---|---|
| Mean Difference (MD) | All studies use the same scale |
| Standardized Mean Difference (SMD) | Studies use different scales for the same construct |
| — Cohen's d | Most common SMD |
| — Hedges' g | Corrected for small sample bias (preferred) |

### Time-to-event outcomes

| Measure | When to use |
|---|---|
| Hazard Ratio (HR) | Standard for survival data |

### Diagnostic accuracy

| Measure | When to use |
|---|---|
| Sensitivity/Specificity | Per-study estimates |
| DOR | Diagnostic odds ratio |
| SROC curve | Summary across studies |
| LR+/LR− | Likelihood ratios |

### Proportions (single-arm)

| Measure | When to use |
|---|---|
| Proportion (with logit or Freeman-Tukey transformation) | Prevalence, incidence, single-arm treatment rates |

---

## Statistical Models

### Fixed-effect model
- Assumes one true effect common to all studies
- Variation between studies is due solely to sampling error
- Weights studies by inverse variance (favors larger studies)
- Use when: studies are very similar (narrow PICO), goal is to estimate effect in a specific population

### Random-effects model
- Assumes true effects vary across studies (distribution of effects)
- Accounts for both within-study and between-study variance (τ²)
- Distributes weight more evenly (smaller studies get relatively more weight)
- Use when: clinical/methodological heterogeneity expected (broader PICO)
- Default recommendation for most medical meta-analyses

### Model selection rationale
Choose BEFORE seeing heterogeneity statistics. Base on:
1. Similarity of studies in PICO elements
2. Whether the goal is to generalize beyond included studies (→ RE) or estimate a specific effect (→ FE)
3. Run both as sensitivity analysis to check robustness

---

## Meta-Analysis in R

### Dichotomous outcomes

```r
library(meta)

# Binary outcomes (events/total per group)
m <- metabin(
  event.e = events_intervention,
  n.e = n_intervention,
  event.c = events_control,
  n.c = n_control,
  studlab = study_id,
  data = dat,
  sm = "RR",           # "RR", "OR", or "RD"
  method = "MH",        # Mantel-Haenszel (default for FE)
  random = TRUE,
  fixed = TRUE,
  method.tau = "DL",    # DerSimonian-Laird
  hakn = TRUE           # Hartung-Knapp adjustment for RE CI
)
forest(m, sortvar = TE, prediction = TRUE)
```

### Continuous outcomes

```r
# Continuous outcomes (mean, SD, n per group)
m <- metacont(
  n.e = n_intervention,
  mean.e = mean_intervention,
  sd.e = sd_intervention,
  n.c = n_control,
  mean.c = mean_control,
  sd.c = sd_control,
  studlab = study_id,
  data = dat,
  sm = "MD",            # "MD" or "SMD"
  random = TRUE,
  fixed = TRUE,
  method.smd = "Hedges", # Hedges' g for SMD
  method.tau = "REML"    # Restricted maximum likelihood
)
forest(m, sortvar = TE, prediction = TRUE)
```

### Proportions (single-arm)

```r
m <- metaprop(
  event = events,
  n = total,
  studlab = study_id,
  data = dat,
  sm = "PLOGIT",        # logit transformation (recommended)
  random = TRUE,
  method.tau = "DL"
)
forest(m)
```

### Generic inverse-variance (pre-calculated effects)

```r
library(metafor)

m <- rma(
  yi = log_effect,      # log(OR), log(RR), or log(HR)
  sei = se_log_effect,  # SE of log-transformed effect
  data = dat,
  method = "REML"       # Random-effects estimator
)
forest(m, slab = dat$study_id)
```

---

## Forest Plot Customization

```r
# Publication-quality forest plot
forest(m,
  sortvar = TE,           # Sort by effect size
  prediction = TRUE,      # Show prediction interval
  print.tau2 = TRUE,      # Show tau²
  print.I2 = TRUE,        # Show I²
  print.pval.Q = TRUE,    # Show Q-test p-value
  leftcols = c("studlab", "n.e", "n.c"),
  leftlabs = c("Study", "N (Int)", "N (Ctrl)"),
  rightcols = c("effect", "ci"),
  rightlabs = c("RR", "95% CI"),
  col.diamond = "steelblue",
  col.predict = "darkred",
  xlab = "Risk Ratio (log scale)",
  smlab = "",
  fs.xlab = 12
)
```

---

## Heterogeneity Assessment

### Statistics

| Statistic | Interpretation |
|---|---|
| Cochran's Q | Tests null hypothesis of homogeneity. Low power with few studies. P < 0.10 suggests heterogeneity. |
| I² | Proportion of variability due to heterogeneity (not chance). 0–40% low, 30–60% moderate, 50–90% substantial, 75–100% considerable. |
| τ² (tau-squared) | Absolute between-study variance. τ is in the same units as the effect. |
| Prediction interval | Range within which the true effect of a future study would fall 95% of the time. More informative than I² alone. |

### Important
- I² thresholds overlap — interpretation depends on context and visual inspection
- Low I² does NOT guarantee homogeneity (may reflect low power)
- High I² does NOT invalidate pooling — investigate sources first
- ALWAYS report I², τ², Q (with df and p-value), and prediction interval

---

## Subgroup and Sensitivity Analyses

### Subgroup analyses (pre-specified in protocol)
```r
# Subgroup by variable
update(m, subgroup = variable_name, print.subgroup.name = TRUE)
```

Common subgroup variables: study design, risk of bias, intervention dose, disease severity, geographic region, follow-up duration.

### Sensitivity analyses

| Analysis | Purpose |
|---|---|
| Leave-one-out | Test influence of each study |
| Exclude high RoB studies | Test robustness to quality |
| FE vs RE comparison | Test model sensitivity |
| Exclude outliers | Test influence of extreme values |
| Change effect measure | OR vs RR for dichotomous |
| Exclude studies with imputed data | Test influence of conversions |

```r
# Leave-one-out analysis
library(metafor)
leave1out(m)

# Influence diagnostics
inf <- influence(m)
plot(inf)
```

---

## Publication Bias

### Assessment (only when ≥10 studies)

```r
# Funnel plot
funnel(m, xlab = "Effect Size")

# Egger's regression test (continuous outcomes)
metabias(m, method = "Egger")

# Peters' test (dichotomous outcomes — preferred over Egger for OR)
metabias(m, method = "Peters")

# Trim-and-fill
tf <- trimfill(m)
funnel(tf)
forest(tf)  # Shows imputed studies
```

### Interpretation
- Symmetric funnel → low suspicion of publication bias
- Asymmetric funnel → possible publication bias, but also small-study effects, heterogeneity, or chance
- Egger's p < 0.10 → suggests asymmetry
- Trim-and-fill: provides adjusted estimate but is exploratory, not definitive

---

## Narrative Synthesis (SWiM)

When meta-analysis is not appropriate, follow Synthesis Without Meta-Analysis (SWiM) guidelines:

1. **Group studies** by population, intervention, outcome, or study design
2. **Report direction of effects** — how many studies favor intervention vs control
3. **Report magnitude** — describe effect sizes and CIs per study
4. **Do NOT vote-count statistical significance** — e.g., avoid "4 of 6 studies found significant effects"
5. **Present in structured tables** — study characteristics + outcomes side by side
6. **Discuss heterogeneity qualitatively** — explain why studies differ

---

## Transparency & Output Requirements

### Required output file: `outputs/06_meta_analysis_results_YYYY-MM-DD.md`

For every meta-analysis performed, document:

1. **Study-level data table**: Study ID, DOI (clickable), sample sizes, effect estimate, CI, weight
2. **Pooled estimate**: effect, CI, model, tau method
3. **Heterogeneity**: I², τ², Q (with df and p), prediction interval
4. **Sensitivity analyses**: results with explicit comparison to main analysis
5. **R code**: exact code used, saved as `outputs/06_R_code_YYYY-MM-DD.R`

### Data Verification

Every number in the forest plot must be traceable:
```
Forest plot data point → extraction spreadsheet (04_data_extraction.xlsx)
→ original article (DOI link) → specific table/page
```

### R Code Reproducibility

The R script must:
- Be self-contained (load data from the extraction spreadsheet)
- Include package versions used
- Produce identical results when re-run
- Be saved alongside the output file

---

## Deliverable Checklist

```
Phase 6 checklist:
□ Decision to pool or not justified
□ Effect measure selected with rationale
□ Statistical model selected a priori (FE vs RE)
□ Meta-analysis performed with appropriate R code
□ Forest plot(s) generated for each outcome
□ Heterogeneity assessed (I², τ², Q, prediction interval)
□ Subgroup analyses performed (pre-specified)
□ Sensitivity analyses performed (leave-one-out, RoB exclusion, model comparison)
□ Publication bias assessed (funnel plot + Egger/Peters if ≥10 studies)
□ If narrative synthesis: SWiM guidelines followed
□ All results documented with effect sizes, CIs, and heterogeneity statistics
□ Output file generated: outputs/06_meta_analysis_results_YYYY-MM-DD.md
□ R code saved: outputs/06_R_code_YYYY-MM-DD.R
□ Every data point traceable via DOI to source article
□ Forest plot data matches extraction spreadsheet exactly
```
