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

- **Confusing SD with SE** — leads to overestimated precision and narrow CIs
- **Mixing scales** — ensure all outcomes are in the same direction before pooling
- **Double counting** — when a study has multiple publications, extract from the most complete; do not include the same participants twice
- **Ignoring ITT vs per-protocol** — prefer intention-to-treat analysis; document which was used
- **Extracting study conclusions** — extract raw data and effect estimates, not author interpretations
- **Inconsistent timepoints** — decide a priori which timepoint(s) to extract; apply consistently
- **Not recording "not reported"** — distinguish between "not reported" and "zero" or "none"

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
