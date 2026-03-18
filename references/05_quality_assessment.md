# Phase 5: Quality Assessment / Risk of Bias

## Contents
- Tool selection
- RoB 2 for RCTs
- ROBINS-I for non-randomized studies
- Newcastle-Ottawa Scale
- QUADAS-2 for diagnostic accuracy
- Other tools
- Visualization with `robvis`

---

## Tool Selection Decision Tree

```
What is the study design?
├─ Randomized controlled trial → RoB 2
├─ Non-randomized study of interventions → ROBINS-I (preferred) or MINORS
├─ Non-randomized study of exposures → ROBINS-E or Newcastle-Ottawa Scale
├─ Diagnostic accuracy study → QUADAS-2
├─ Prognostic study → QUIPS
├─ Prevalence/cross-sectional → JBI Critical Appraisal Checklist
├─ Case series → JBI or IHE checklist
└─ Systematic review (umbrella review) → AMSTAR 2 or ROBIS
```

**Assessment must be performed independently by 2 reviewers.** Resolve disagreements by discussion or third reviewer.

---

## RoB 2 (Revised Cochrane Risk of Bias Tool for RCTs)

### Domains

| Domain | Assesses | Key questions |
|---|---|---|
| D1: Randomization process | Selection bias | Was allocation sequence random? Was it concealed? |
| D2: Deviations from interventions | Performance bias | Were participants/personnel aware of assignment? |
| D3: Missing outcome data | Attrition bias | Was outcome data available for all/nearly all participants? |
| D4: Measurement of the outcome | Detection bias | Was outcome assessor blinded? Was measurement appropriate? |
| D5: Selection of reported result | Reporting bias | Were multiple outcome measurements/analyses pre-specified? |

### Judgments per domain
- **Low risk** — the study is judged not to have bias for this domain
- **Some concerns** — there is reason to suspect bias but insufficient evidence
- **High risk** — the study is judged to have significant bias

### Overall judgment
- Low risk of bias: all domains rated "Low risk"
- Some concerns: at least one domain with "Some concerns" but no high risk
- High risk of bias: at least one domain rated "High risk", or multiple "Some concerns"

### Important notes
- **RoB 2 is a per-outcome tool, not per-study.** Each outcome at each timepoint must be assessed separately — different outcomes may have different blinding, measurement, and reporting risks. This is the most common error when using RoB 2 (Cochrane quality screening).
- Do NOT create composite scores — report domain-level judgments
- Provide supporting justification for each judgment with specific quotes or references to the source article
- **Which outcomes must be assessed:** At minimum, assess all outcomes that will appear in the Summary of Findings (SoF) table and be graded with GRADE. The RoB 2 overall judgment feeds directly into the GRADE "risk of bias" domain.
- **Subjective vs objective outcomes:** Blinding (D2, D4) may affect subjective outcomes (e.g., pain, quality of life) differently from objective outcomes (e.g., mortality, lab values). Assess each separately and document the rationale.

### Common errors with RoB 2

| Error | Why it's wrong | Correct approach |
|-------|---------------|-----------------|
| Treating RoB 2 as a study-level tool | Different outcomes within the same study may have different risk of bias profiles | Assess each outcome-timepoint separately |
| Not specifying which outcomes were assessed | Reviewers cannot verify alignment with GRADE | List assessed outcomes explicitly; must match GRADE/SoF outcomes |
| Adding/removing domains without justification | Alters the validated tool structure | Use all 5 domains. If a domain is not applicable, justify and rate as "Low risk" |
| Conflating "no information" with "low risk" | Absence of evidence about bias does not mean low bias | Rate as "Some concerns" when information is insufficient to judge |

---

## ROBINS-I (Non-Randomized Studies of Interventions)

### Domains

| Domain | Assesses |
|---|---|
| D1: Confounding | Were important confounders controlled? |
| D2: Selection of participants | Was selection into the study related to intervention and outcome? |
| D3: Classification of interventions | Was intervention status well defined and recorded? |
| D4: Deviations from intended interventions | Were there deviations that affected the outcome? |
| D5: Missing data | Were outcome data missing differentially? |
| D6: Measurement of outcomes | Was outcome measurement influenced by knowledge of intervention? |
| D7: Selection of reported result | Were multiple analyses performed and selectively reported? |

### Judgments: Low, Moderate, Serious, Critical, No information

---

## Newcastle-Ottawa Scale (NOS)

Used for cohort and case-control studies. Scores 0–9 stars across three categories:

### Cohort studies

| Category | Items | Max stars |
|---|---|---|
| Selection | Representativeness, selection of non-exposed, ascertainment of exposure, outcome absent at start | 4 |
| Comparability | Controls for most important factor + additional factor | 2 |
| Outcome | Assessment method, adequate follow-up length, adequacy of follow-up | 3 |

### Case-control studies

| Category | Items | Max stars |
|---|---|---|
| Selection | Case definition, representativeness, selection of controls, definition of controls | 4 |
| Comparability | Controls for most important factor + additional factor | 2 |
| Exposure | Ascertainment, same method for cases/controls, non-response rate | 3 |

### Quality thresholds (commonly used, not universally standardized)
- Good quality: ≥7 stars
- Fair quality: 5–6 stars
- Poor quality: <5 stars

---

## QUADAS-2 (Diagnostic Accuracy Studies)

### Domains

| Domain | Risk of bias | Applicability |
|---|---|---|
| Patient selection | Was a consecutive/random sample used? Were exclusions inappropriate? | Do included patients match the review question? |
| Index test | Was the test conducted/interpreted without knowledge of reference? Was threshold pre-specified? | Does the index test match the review question? |
| Reference standard | Was it conducted/interpreted independently? Is it likely to correctly classify? | Does it match the review question? |
| Flow and timing | Was there appropriate interval? Did all patients receive the same reference? Were all included? | — |

---

## Visualization with `robvis` (R Package)

### Traffic light plot (per-study, per-domain)

```r
library(robvis)

# Data format: study name + domain judgments + overall
rob_data <- data.frame(
  Study = c("Smith 2020", "Jones 2021", "Lee 2022"),
  D1 = c("Low", "Some concerns", "High"),
  D2 = c("Low", "Low", "Some concerns"),
  D3 = c("Low", "Low", "Low"),
  D4 = c("Some concerns", "Low", "High"),
  D5 = c("Low", "Some concerns", "Low"),
  Overall = c("Some concerns", "Some concerns", "High")
)

rob_traffic_light(rob_data, tool = "ROB2")
```

### Summary plot (proportion per domain)

```r
rob_summary(rob_data, tool = "ROB2")
```

### Supported tools in robvis
- `"ROB2"` — RoB 2 for RCTs
- `"ROBINS-I"` — non-randomized studies
- `"QUADAS-2"` — diagnostic accuracy
- `"ROB1"` — original Cochrane RoB tool (legacy)

### Exporting
```r
# Save as PNG
ggsave("rob_traffic_light.png", width = 10, height = 6, dpi = 300)
ggsave("rob_summary.png", width = 8, height = 4, dpi = 300)
```

---

## Presenting Quality Assessment Results

### In the manuscript
- **Methods:** Describe which tool was used and why, how many reviewers, how conflicts were resolved
- **Results:** Present summary table with domain-level judgments for all studies
- **Figure:** Include traffic light and/or summary bar plot
- **Discussion:** Discuss how quality findings affect confidence in the overall results

### Do NOT
- Create a single composite quality score
- Exclude studies based solely on quality scores
- Use quality as the sole criterion for sensitivity analysis (pre-specify in protocol)
- Omit RoB methods for non-randomized studies when the review includes them
- Use RoB 1 domain modifications without clear justification

### Non-randomized studies: reporting requirements

When the review includes non-randomized studies (cohort, case-control, cross-sectional), the protocol and manuscript must describe the RoB assessment for these designs with the **same level of detail** as for RCTs:

| Element | Requirement |
|---------|-------------|
| Tool selection | ROBINS-I (interventions), ROBINS-E (exposures), NOS, or JBI — specify which and why |
| Assessors | ≥2 independent assessors, conflict resolution method |
| Domains assessed | List all domains for the selected tool |
| Author contact | Plan for obtaining missing information |
| Integration with GRADE | Explain how non-randomized study risk of bias affects GRADE certainty (note: observational studies start at Low certainty) |

---

## Transparency & Output Requirements

### Required output file: `outputs/05_rob_assessment_YYYY-MM-DD.xlsx`

Every risk of bias judgment must include:

| Column | Requirement |
|--------|-------------|
| Study ID | First author + year |
| DOI | `https://doi.org/...` — clickable link to the source |
| Domain | The specific RoB domain being assessed |
| Judgment | Low / Some concerns / High (or tool-specific levels) |
| Supporting evidence | Direct quote or specific observation from the study |
| Source location | Page, section, or table where the evidence was found |

### Traceability

A peer reviewer must be able to:
1. Click the DOI to open the original article
2. Go to the cited page/section
3. Find the evidence supporting the RoB judgment
4. Independently verify whether the judgment is appropriate

---

## Deliverable Checklist

```
Phase 5 checklist:
□ Appropriate RoB tool selected for study design (RoB 2, ROBINS-I, NOS, QUADAS-2, etc.)
□ Assessment performed independently by 2 reviewers
□ Domain-level judgments recorded with supporting justification (specific quotes/references)
□ RoB 2 assessed PER OUTCOME (not per study) — each GRADE/SoF outcome assessed separately
□ Subjective and objective outcomes assessed separately for blinding domains
□ DOI included for every assessed study
□ Source location (page/section) documented for each judgment
□ Overall judgment derived per outcome-timepoint
□ Non-randomized studies: RoB methods reported with same detail as RCTs
□ Disagreements resolved and documented
□ Traffic light plot generated
□ Summary plot generated
□ Results table prepared for manuscript
□ Sensitivity analysis planned for studies at high/unclear risk
□ RoB judgments consistent with GRADE risk-of-bias domain assessments
□ Output file generated: outputs/05_rob_assessment_YYYY-MM-DD.xlsx
```
