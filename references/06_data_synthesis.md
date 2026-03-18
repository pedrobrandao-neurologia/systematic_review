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

### Fixed-effect (common-effect) model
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
- **Caution:** random-effects gives relatively more weight to small studies; in the presence of small-study effects or publication bias, this can amplify biased estimates

### Model selection rationale

**CRITICAL: Do NOT use I² or Q statistics to choose between models.** This is one of the most common analytical errors in systematic reviews (Kanellopoulou et al., 2025; Cochrane Handbook Chapter 10).

**Why I²-based switching is wrong:**
- Q and I² have low power when studies are few or small — a non-significant Q does NOT mean homogeneity
- Switching models based on I² thresholds (e.g., "FE if I² < 50%, RE otherwise") makes the analysis data-dependent and introduces bias
- The model choice should reflect the **conceptual question**, not the observed heterogeneity

**Correct approach — choose BEFORE seeing heterogeneity statistics, based on:**
1. **Clinical reasoning:** Do you expect the true effect to vary across studies due to differences in populations, interventions, settings, or study conduct? If yes → random-effects.
2. **Goal of inference:** Estimate the effect in a specific population (→ FE) or generalize to a range of populations (→ RE)?
3. **Pre-specify in the protocol** — document the rationale
4. **Run both models as sensitivity analysis** to assess robustness
5. **Consider small-study effects:** if publication bias is suspected, be cautious with RE (it gives more weight to small, potentially biased studies)

### Effect Measure Selection: MD vs SMD

| Situation | Use | Rationale |
|-----------|-----|-----------|
| All studies use the same outcome scale | MD (Mean Difference) | Clinically interpretable in original units |
| Studies use different scales for the same construct | SMD (Standardized Mean Difference) | Standardizes across scales; use Hedges' g |
| Only one study for an outcome | MD only | SMD is meaningless for a single study — there is nothing to standardize across |
| SMD results need interpretation | Convert back to a familiar scale or use Cohen's benchmarks | SMD alone is not clinically interpretable. Cohen's d: 0.2 = small, 0.5 = moderate, 0.8 = large |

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

## Unit-of-Analysis Errors: Prevention and Handling

Unit-of-analysis errors occur when participants are counted more than once in a meta-analysis, inflating precision and potentially biasing the pooled estimate. Three common sources require specific handling.

### Multiarm trials

When a study has multiple intervention arms compared to a single control arm, including each comparison separately **double-counts** control participants.

**Approaches (in order of preference):**

| Approach | When to use | How |
|----------|-------------|-----|
| **Combine intervention arms** | When intervention arms are sufficiently similar | Sum events and N across intervention arms; compare combined group to control |
| **Select most relevant arm** | When one arm clearly matches the review question best | Include only the most relevant comparison; document the rationale |
| **Split the shared control** | When intervention arms must remain separate | Divide control events and N proportionally across comparisons (for dichotomous: split events and N; for continuous: divide N, keep mean and SD unchanged). **Note:** splitting violates randomization — use only if other approaches are infeasible |
| **Network meta-analysis** | When comparing multiple interventions is the goal | Preserves all arms and accounts for within-study correlation |

```r
# Example: Combining two intervention arms for dichotomous data
# Study C has 3 arms: Drug A (30/100), Drug B (25/95), Placebo (15/100)
# Combined intervention: events = 30+25 = 55, N = 100+95 = 195
# Compare: 55/195 vs 15/100

# Example: Splitting control arm for dichotomous data
# Comparison 1 (Drug A vs Placebo_half): 30/100 vs 8/50
# Comparison 2 (Drug B vs Placebo_half): 25/95 vs 7/50
# Note: control 15 events split as ~8 and ~7 (proportional); N=100 split as 50+50
```

### Cluster-randomized trials

In cluster RCTs, the unit of randomization is the cluster (school, clinic, community), not the individual. Including unadjusted data inflates precision.

**Adjustment method:**
1. Obtain the ICC (intra-cluster correlation coefficient) and average cluster size (m)
2. Calculate the design effect: DE = 1 + (m − 1) × ICC
3. Calculate effective sample size: N_effective = N / DE
4. For dichotomous data: divide both events and total by DE
5. **Add a footnote to the forest plot** documenting the adjustment

```r
# Example: Cluster RCT with ICC = 0.05, average cluster size m = 20
# Design effect = 1 + (20-1) * 0.05 = 1.95
# If N = 400 → effective N = 400/1.95 ≈ 205
# If events = 60 → adjusted events = 60/1.95 ≈ 31
```

**Detection:** If the sample sizes in the forest plot match the raw (unadjusted) N from a known cluster RCT, the adjustment was likely not applied.

### Cross-over trials

Cross-over trials measure the same participants under both conditions. Analyzing as parallel-group data ignores the paired nature and underestimates precision.

**Preferred handling:**
1. Use the paired analysis (mean difference and SE of within-person differences) if reported
2. If only parallel-group summary data available, impute the correlation using: SE_paired = √(SE_A² + SE_B² − 2 × r × SE_A × SE_B), with r estimated from similar studies or assumed conservatively (e.g., r = 0.5)
3. See Cochrane Handbook Section 23.2 for detailed guidance

### Multiple timepoints from the same study

When a forest plot shows subgroups by timepoint (e.g., 4, 8, 12 weeks) and the same participants contribute to each timepoint:

- **Do NOT include all timepoints in a single pooled estimate** — this double/triple-counts participants
- **Options:** (a) select a single primary timepoint per study (pre-specified); (b) present subgroups by timepoint with the overall pooled estimate **disabled**; (c) use methods for correlated data

---

## Forest Plot Visual Inspection Checklist

**Before accepting any forest plot as final, systematically check for these patterns** (Cochrane editorial quality screening):

| What to check | Red flag | Likely cause | Action |
|----------------|----------|-------------|--------|
| Study pointing opposite direction to all others | Single study with CI not overlapping any other, plus I² > 90% | Swapped intervention/control data, or omitted negative sign | Verify data entry against source article |
| Study with disproportionate weight | Weight >90% for a study with moderate sample size, while larger studies have <5% weight | SE entered as SD | Verify variability metric against source. SD = SE × √n |
| Extreme outlier | Study effect far from all others, CI does not overlap with any other study | Data entry error, SE/SD confusion, genuinely different population, or omitted negative sign | Verify all extracted data. Conduct sensitivity analysis ±outlier. If legitimate, discuss in text |
| Same study appearing multiple times | Study ID appears in >1 row of the same forest plot without explicit labeling as separate outcomes | Unit-of-analysis error (multiarm or multiple timepoints) | Apply multiarm handling or select one timepoint |
| Pooled estimate at bottom of subgrouped plot | Overall diamond present when subgroups represent correlated data (same participants at different timepoints) | Double/triple counting | Disable overall pooled estimate or use one timepoint per study |
| Text-forest plot discrepancy | Effect estimates, absolute risks, or sample sizes in the text differ from forest plot values | Reporting error or outdated text after re-analysis | Reconcile text with forest plot; update whichever is incorrect |
| Methods-results inconsistency | Methods state MD but forest plot shows SMD, or methods state RE but forest uses FE | Analytical deviation from protocol | Use the pre-specified method, or document and justify deviation |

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

### Subgroup analyses: requirements and common errors

**Subgroup analyses are hypothesis-generating, never confirmatory.** Four errors are especially prevalent (Cochrane Handbook Chapter 10; Donegan et al., 2015):

| Error | Why it's wrong | Correct approach |
|-------|---------------|-----------------|
| **Post-hoc subgroups** | Subgroups defined after seeing results inflate false-positive rate (Type I error) | Pre-specify all subgroup analyses in the protocol with clinical rationale |
| **Interpreting by individual subgroup significance** | "Effect present in subgroup A (p < 0.05), absent in B (p > 0.05), therefore A benefits more" — this is logically invalid | Use the **formal test for subgroup differences** (interaction test). Only when p_interaction < 0.10 is there evidence of a subgroup effect |
| **Too few studies per subgroup** | Subgroup analysis with 2–3 studies per subgroup has no power to detect real differences | Recommend ≥10 studies per subgroup for meaningful results. With fewer, report descriptively only |
| **Subgroups applied to all outcomes** | Multiplying comparisons across many outcomes increases false-positive risk | Restrict subgroup analyses to primary outcomes. Apply to secondary outcomes only with strong justification |

**Criteria for interpreting subgroup results** (Richardson, Garner & Donegan, 2019):
1. Is the subgroup effect statistically significant (p_interaction < 0.10)?
2. Was the subgroup pre-specified with a directional hypothesis?
3. Is there biological or clinical plausibility for the interaction?
4. Is there consistent evidence from other studies or domains?
5. Is residual heterogeneity within each subgroup reduced?
6. Are the subgroups similar in number of studies and participants?
7. Could confounding explain the apparent subgroup difference?

### Subgroup analysis in R
```r
# Subgroup by variable — ALWAYS check the interaction test
m_sub <- update(m, subgroup = variable_name, print.subgroup.name = TRUE)
# The output includes:
# - Test for subgroup differences (Q_between, df, p) ← THIS is the interaction test
# - I² within each subgroup ← check if heterogeneity is reduced
# - Individual subgroup estimates ← do NOT interpret these in isolation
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

## Interpretation Consistency Rules

**Apply these rules uniformly to every outcome, regardless of whether the result favors or disfavors the intervention:**

### Rule 1: Same criteria, every time
Pre-specify what constitutes a "clinically meaningful" effect for each outcome before seeing results. For example: "An MD of ≥3 points on the UPDRS-III is considered clinically meaningful." Apply this threshold consistently.

### Rule 2: CI interpretation, not just point estimates
- CI excludes null AND crosses clinical significance threshold → "clinically significant effect"
- CI excludes null but effect is below clinical significance threshold → "statistically significant but clinically uncertain"
- CI crosses null → "consistent with both benefit and harm" (do NOT say "no effect")
- CI crosses null but is very wide → "evidence is very uncertain"
- CI crosses null but is narrow around null → "likely no meaningful effect"

### Rule 3: Never say "no effect" from imprecise evidence
A non-significant result from a few small studies means "the evidence is insufficient to determine whether there is an effect." It does NOT mean "the intervention has no effect." Formulate as: "The evidence is uncertain about the effect of [intervention] on [outcome]."

### Rule 4: Absolute effects alongside relative effects
For every dichotomous outcome, present both:
- Relative effect: RR = 0.75 (95% CI: 0.60–0.94)
- Absolute effect: 50 fewer per 1000 (95% CI: 12 to 80 fewer)

Absolute effects make clinical relevance tangible, especially for decision-makers.

### Rule 5: Heterogeneity context
- I² = 0% does NOT guarantee homogeneity (low power with few studies)
- I² = 70% does NOT invalidate pooling — investigate sources first, then decide
- Always report the prediction interval alongside I² — it shows the range of plausible true effects across settings
- If I² ≈ 100%, question whether the studies are measuring the same thing at all. A forced pooled estimate may not represent any real population.

### Rule 6: Conflicts of interest awareness
Note and discuss substantial conflicts of interest in primary studies. When studies funded by industry or with conflicted authors show different results from independent studies, this should be explicitly discussed and may warrant sensitivity analysis.

---

## Deliverable Checklist

```
Phase 6 checklist:
□ Decision to pool or not justified
□ Effect measure selected with rationale (MD vs SMD correctly applied)
□ Statistical model selected a priori (FE vs RE) — NOT based on I² thresholds
□ Meta-analysis performed with appropriate R code
□ Forest plot(s) generated for each outcome
□ FOREST PLOT VISUAL INSPECTION completed (see checklist above)
□ SD vs SE verified for all studies (especially highest-weight study)
□ Heterogeneity assessed (I², τ², Q, prediction interval)
□ Unit-of-analysis errors checked (multiarm, cluster, cross-over, multiple timepoints)
□ Subgroup analyses performed (pre-specified, interaction test reported)
□ Sensitivity analyses performed (leave-one-out, RoB exclusion, model comparison)
□ Publication bias assessed (funnel plot + Egger/Peters if ≥10 studies)
□ If narrative synthesis: SWiM guidelines followed
□ All results documented with effect sizes, CIs, and heterogeneity statistics
□ Interpretation consistency rules applied to all outcomes
□ Both relative and absolute effects reported for dichotomous outcomes
□ Output file generated: outputs/06_meta_analysis_results_YYYY-MM-DD.md
□ R code saved: outputs/06_R_code_YYYY-MM-DD.R
□ Every data point traceable via DOI to source article
□ Forest plot data matches extraction spreadsheet exactly
□ Data entry verified: highest-weight study checked against source; 1 random study per outcome verified
```
