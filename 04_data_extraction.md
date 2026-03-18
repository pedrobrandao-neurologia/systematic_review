# Phase 4: Data Extraction

## Contents
- Extraction form design
- Standard data fields
- Outcome data handling
- Pilot testing
- Common pitfalls

---

## Extraction Form Design

Create a standardized spreadsheet (.xlsx) with the following structure:

### Sheet 1: Study Characteristics

| Field | Description |
|---|---|
| Study ID | First author + year (e.g., "Smith 2023") |
| Full reference | Complete citation |
| **DOI** | **`https://doi.org/10.xxxx/xxxxx` — MANDATORY for every study** |
| **PMID** | **PubMed ID (if available)** |
| **Full-text access method** | **How full text was obtained (see Phase 8)** |
| Country | Country where study was conducted |
| Study design | RCT, cohort, case-control, cross-sectional, etc. |
| Setting | Hospital, outpatient, community, etc. |
| Funding source | Specify or "Not reported" |
| Conflicts of interest | As declared by study authors |
| Registration | Trial registry number if applicable |
| Follow-up duration | Months/years |
| Total sample size | N randomized or enrolled |

### Sheet 2: Population Characteristics

| Field | Description |
|---|---|
| Study ID | Link to Sheet 1 |
| N per group | Intervention / control |
| Age (mean ± SD or median [IQR]) | Per group |
| Sex (% female) | Per group |
| Disease severity | Baseline measure per group |
| Disease duration | Per group |
| Key comorbidities | If reported |
| Inclusion criteria (study-level) | As stated in the study |
| Exclusion criteria (study-level) | As stated in the study |
| Loss to follow-up (n, %) | Per group |

### Sheet 3: Intervention Details

| Field | Description |
|---|---|
| Study ID | Link to Sheet 1 |
| Intervention description | Type, dose, frequency, duration |
| Comparator description | Type, dose, frequency, duration |
| Co-interventions | Allowed or prohibited |
| Compliance/adherence | How measured, rates |

### Sheet 4: Outcomes

| Field | Description |
|---|---|
| Study ID | Link to Sheet 1 |
| Outcome name | As defined by the study |
| Outcome measure/instrument | Name, version, subscale |
| Scale direction | Higher = better or worse |
| Scale range | Min–max possible score |
| Timepoint | When measured |
| Intervention group: n, mean, SD | Or events/total for dichotomous |
| Control group: n, mean, SD | Or events/total for dichotomous |
| Effect estimate | If reported (OR, RR, MD, HR, etc.) |
| 95% CI | Lower–upper |
| P-value | As reported |
| **Data source location** | **Page number, table number, or figure from which this data was extracted** |
| **Data conversion applied?** | **If data was converted (e.g., median→mean), document the original values and method** |

---

## Outcome Data Handling

### Continuous outcomes

**Required for meta-analysis:** n, mean, SD per group.

**Common conversions:**

| Reported as | Convert to mean ± SD using |
|---|---|
| Median + range | Wan et al. (2014) method |
| Median + IQR | Wan et al. (2014) method |
| Mean + SE | SD = SE × √n |
| Mean + 95% CI | SD = √n × (upper CI − lower CI) / 3.92 |
| Change scores | Preferred over final values if available |
| P-value only | Back-calculate effect size using `esc` package in R |

```r
# Wan et al. method in R
library(estmeansd)
# From median, q1, q3, and n
bc.mean.sd(q1.val = Q1, med.val = MEDIAN, q3.val = Q3, n = N)
# From median, min, max, and n
bc.mean.sd(min.val = MIN, med.val = MEDIAN, max.val = MAX, n = N)
```

### Dichotomous outcomes

**Required for meta-analysis:** events and total n per group.

| Reported as | Extract |
|---|---|
| Events/total per group | Directly usable |
| Percentages | Back-calculate: events = % × n / 100 |
| OR/RR + CI only | Use `escalc()` in metafor with log transformation |
| Kaplan-Meier curves | Extract events/at-risk using DigitizeIt or WebPlotDigitizer |

### Time-to-event outcomes

**Required:** HR + 95% CI (or log HR + SE).

If HR not directly reported, extract from Kaplan-Meier curves using Tierney et al. (2007) methods.

---

## Pilot Testing

1. Select 3–5 representative studies (different designs, quality levels)
2. Both extractors independently complete extraction forms
3. Compare results, identify discrepancies
4. Revise form for clarity (add definitions, dropdown options, examples)
5. Resolve ambiguities in extraction rules BEFORE full extraction

---

## Extraction Process

1. Both reviewers extract independently
2. Compare extractions — discrepancies resolved by:
   - Discussion between reviewers
   - Third reviewer adjudication
   - Returning to source study
3. Create a master extraction dataset
4. Contact original study authors for missing data (allow 2–4 weeks for response)

---

## Common Pitfalls

- **Confusing SD with SE** — leads to overestimated precision and narrow CIs (see detailed detection guide below)
- **Swapping intervention and control groups** — reversing the data between groups produces a study effect in the opposite direction, artificially inflating heterogeneity (I² can reach >95%). Always cross-check group labels against the source article.
- **Omitting negative signs** — forgetting a negative sign on a mean value places the result on the wrong side of the forest plot. Verify the direction of all effect estimates.
- **Mixing scales** — ensure all outcomes are in the same direction before pooling. Document scale direction (higher = better or worse) for each instrument.
- **Double counting** — when a study has multiple publications, extract from the most complete; do not include the same participants twice
- **Unit-of-analysis errors in multiarm trials** — when a study has >2 arms, do NOT include the shared control arm multiple times in the same meta-analysis. Combine intervention arms or split the control proportionally. See Phase 6 for detailed guidance.
- **Ignoring ITT vs per-protocol** — prefer intention-to-treat analysis; document which was used
- **Extracting study conclusions** — extract raw data and effect estimates, not author interpretations
- **Inconsistent timepoints** — decide a priori which timepoint(s) to extract; apply consistently
- **Not recording "not reported"** — distinguish between "not reported" and "zero" or "none"
- **Cluster RCT data without adjustment** — if the study is a cluster-randomized trial, record the ICC and cluster size alongside raw data. Flag the study for adjustment in Phase 6.
- **Cross-over trial data** — record whether data comes from a paired or parallel analysis. Flag for appropriate handling in Phase 6.

---

## SD vs SE Detection and Verification

**This is one of the most common and consequential errors in meta-analyses** (Kanellopoulou et al., 2025). Because SE = SD/√n, the SE is always smaller than the SD. Accidentally entering SE as SD inflates precision dramatically, giving the study disproportionate weight.

### How to detect SD/SE confusion

| Check | What to look for |
|-------|-----------------|
| **Read the source carefully** | Check table headers, footnotes, figure legends. Authors may report "mean ± SE" or "mean (SE)" — do not assume it is SD. |
| **Plausibility check** | For a study with n = 100: if the reported "SD" seems ~10× smaller than SD values from similar-sized studies in the same meta-analysis, it may be SE. Verify: SD_expected ≈ reported_value × √n. |
| **Weight check in forest plot** | Two studies with similar sample sizes should have roughly comparable weights. If one study receives vastly more weight (e.g., 95% vs 2%), the high-weight study likely has SE entered as SD. |
| **Compare to known benchmarks** | For well-studied outcome instruments (e.g., UPDRS-III, HAM-D, SF-36), compare the reported SD to published normative data or to SDs from other studies using the same instrument. |

### What to record in the extraction form

For every continuous outcome data point, add:

| Field | Value |
|-------|-------|
| Variability metric as reported | "SD" / "SE" / "95% CI" / "IQR" / "range" |
| Original reported value | [the value from the article] |
| Conversion applied? | Yes/No |
| Conversion formula | e.g., "SD = SE × √n = 2.3 × √64 = 18.4" |
| Final SD used in analysis | [the value entered into the meta-analysis] |
| Source location | [page, table, figure] |

### Verification rule

**Before running any meta-analysis, verify SD values for all studies contributing to primary outcomes:**

1. For the study assigned the **largest weight**: go back to the source article and confirm the variability metric
2. For any study whose weight is **disproportionate to its sample size**: verify SD vs SE
3. For any **outlier** in the forest plot: verify all extracted data against the source

---

## Multiarm Trial Data Extraction

When extracting data from studies with >2 arms:

1. **Record data from ALL relevant arms** in separate rows, clearly labeled
2. **Flag the study** as multiarm in the extraction form (add column: "Multiarm study? Y/N")
3. **Document which arms are relevant** to the review question
4. **Do NOT split the control arm** at this stage — handle in Phase 6
5. **Record the total N randomized to the shared arm** — this is needed to verify that double-counting is avoided

| Field | Example |
|-------|---------|
| Study ID | Smith 2023 |
| Multiarm study? | Yes (3 arms) |
| Arms in study | Arm A: Drug high dose; Arm B: Drug low dose; Arm C: Placebo |
| Arms relevant to review | A, B, C |
| Shared arm | C (Placebo) — N = 50 |
| Handling planned | Combine A + B vs C (see Phase 6) |

---

## Transparency & Output Requirements

### Required output files

1. **`outputs/04_data_extraction_YYYY-MM-DD.xlsx`** — the complete extraction spreadsheet
2. **`outputs/04_full_text_access_log_YYYY-MM-DD.md`** — how each full text was obtained

### Data Traceability

**Every single data point must be traceable to its source.** For each number extracted:
- The DOI links directly to the article
- The "Data source location" field specifies exactly where in the article (e.g., "Table 2, row 3" or "Results section, paragraph 2, page 1245")
- If data was converted, both the original and converted values are recorded with the method used

### Full-Text Access Log

Document how each article's full text was obtained (see Phase 8 for details):
- Open Access via PMC
- Institutional subscription
- Interlibrary loan
- Author contact (with date of request and response)
- Preprint server
- Not obtained (must be listed as exclusion in PRISMA diagram)

---

## Deliverable Checklist

```
Phase 4 checklist:
□ Extraction form designed with all required fields
□ Form created as .xlsx with separate sheets
□ DOI included for every study (mandatory)
□ Full-text access method documented for every study
□ Pilot testing completed on 3–5 studies
□ Form revised based on pilot
□ Extraction completed independently by 2 reviewers
□ Discrepancies resolved and documented
□ Data conversions performed where needed (SE→SD, median→mean, etc.)
□ Data source location documented for every extracted data point
□ Missing data: authors contacted with documentation
□ Master extraction dataset finalized
□ Units standardized across studies
□ Output files generated: 04_data_extraction.xlsx + 04_full_text_access_log.md
□ All data points independently verifiable via DOI + page/table reference
```
