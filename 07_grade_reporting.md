# Phase 7: GRADE Assessment & Manuscript Reporting

## Contents
- GRADE framework
- Summary of Findings table
- PRISMA 2020 checklist compliance
- Manuscript structure
- Common reporting errors

---

## GRADE Framework

GRADE (Grading of Recommendations, Assessment, Development and Evaluation) assesses **certainty of evidence per outcome**, not per study.

### Starting certainty

| Study design | Starting level |
|---|---|
| RCTs | High (⊕⊕⊕⊕) |
| Observational studies | Low (⊕⊕○○) |

### Domains that lower certainty (rate down)

| Domain | Rate down when... | Levels |
|---|---|---|
| Risk of bias | Most studies contributing to the estimate are at high/unclear RoB for the outcome | −1 (serious) or −2 (very serious) |
| Inconsistency | I² >50%, prediction interval crosses null, direction of effects varies substantially | −1 or −2 |
| Indirectness | Population, intervention, comparator, or outcome differs from the review question | −1 or −2 |
| Imprecision | Wide CIs crossing clinically meaningful thresholds; small total sample size (OIS not met) | −1 or −2 |
| Publication bias | Funnel plot asymmetry, Egger's test significant, missing studies suspected | −1 or −2 |

### Domains that raise certainty (rate up — observational only)

| Domain | Rate up when... |
|---|---|
| Large effect | RR >2 or <0.5 with no plausible confounders (+1); RR >5 or <0.2 (+2) |
| Dose-response | Clear gradient observed |
| Residual confounding | All plausible confounders would reduce the observed effect |

### Final certainty levels

| Level | Meaning |
|---|---|
| High (⊕⊕⊕⊕) | Very confident that the true effect lies close to the estimate |
| Moderate (⊕⊕⊕○) | Moderately confident; the true effect is likely close but may be substantially different |
| Low (⊕⊕○○) | Limited confidence; the true effect may be substantially different |
| Very low (⊕○○○) | Very little confidence; the true effect is likely substantially different |

### Important: Certainty ≠ effect size
High certainty means confidence in the estimate — the effect may be large, small, or null. You can be highly certain that an intervention has no effect.

---

## GRADE-Calibrated Language for Conclusions

**The language used to describe results MUST match the GRADE certainty level.** Using definitive language with low-certainty evidence, or hedging language with high-certainty evidence, misleads readers (Glenton et al., 2010; Cochrane Handbook Chapter 14).

### Language framework

| GRADE certainty | Important effect detected | No important effect detected |
|----------------|--------------------------|------------------------------|
| **High** (⊕⊕⊕⊕) | "The intervention **reduces/improves** [outcome]" | "The intervention **results in little to no difference** in [outcome]" |
| **Moderate** (⊕⊕⊕○) | "The intervention **probably reduces/improves** [outcome]" | "The intervention **probably results in little to no difference** in [outcome]" |
| **Low** (⊕⊕○○) | "The intervention **may reduce/improve** [outcome]" | "The intervention **may result in little to no difference** in [outcome]" |
| **Very low** (⊕○○○) | "The evidence is **very uncertain** about the effect of the intervention on [outcome]" | "The evidence is **very uncertain** about the effect of the intervention on [outcome]" |

### Key rules

1. **Very low certainty uses the same language regardless of direction** — the evidence is too uncertain to distinguish between effect and no effect
2. **Never use definitive language ("X reduces Y") with moderate, low, or very low certainty**
3. **Never say "no effect" when the evidence is low or very low certainty** — say "the evidence is uncertain"
4. **Always specify the outcome** — "probably reduces mortality" not just "probably effective"
5. **Include the effect magnitude** — "may reduce pain by 1.5 points on a 10-point scale" is more informative than "may reduce pain"

### Common interpretation errors to avoid

| Error | Example | Correction |
|-------|---------|------------|
| **Definitive claim with low certainty** | "The intervention reduces mortality" (GRADE: Low) | "The intervention **may reduce** mortality" |
| **"No effect" from imprecise evidence** | "The analysis shows the intervention has no effect on pain" (3 small studies, wide CI) | "The evidence is **uncertain about whether** the intervention affects pain" |
| **Emphasis on p-value over clinical meaning** | "The result was not statistically significant (p = 0.06)" | "The mean difference was 4.2 points (95% CI: −0.2 to 8.6). This CI is consistent with both a clinically meaningful benefit and no effect" |
| **Ignoring absolute effects** | "RR = 0.75 (0.60–0.94), indicating a significant reduction" | "RR = 0.75 (0.60–0.94), corresponding to 50 fewer events per 1000 (95% CI: 12 to 80 fewer)" |
| **Inconsistent interpretation** | Outcome A (RR 0.80, CI 0.65–0.98): "significant benefit"; Outcome B (RR 1.25, CI 1.02–1.54): "inconclusive" | Apply same criteria to both. Both CIs exclude null → both show "probable effect" at same certainty level |
| **Absence of evidence = evidence of absence** | "Our meta-analysis of 3 studies (N=120) found no evidence that X affects Y, suggesting X is safe" | "The evidence is insufficient (3 studies, N=120, very low certainty) to determine whether X affects Y" |

---

## Summary of Findings (SoF) Table

### Required elements per outcome

| Column | Content |
|---|---|
| Outcome | Name and timepoint |
| № of participants (studies) | Total N (k studies) |
| Certainty of evidence | GRADE rating with symbols |
| Relative effect (95% CI) | RR, OR, or HR with CI |
| Anticipated absolute effects — Risk with control | Baseline risk (per 1000 or natural frequency) |
| Anticipated absolute effects — Risk difference with intervention | Absolute difference (per 1000) with CI |

### Template for continuous outcomes

| Column | Content |
|---|---|
| Outcome | Name and timepoint |
| № of participants (studies) | Total N (k studies) |
| Certainty of evidence | GRADE rating |
| Mean difference or SMD (95% CI) | Effect with CI |
| Plain language interpretation | "X points lower/higher on [scale]" |

### Footnotes
Each rating decision should have a footnote explaining the rationale for downgrading/upgrading.

### Tools for SoF tables
- **GRADEpro GDT** (https://gradepro.org) — official GRADE tool, generates standardized tables
- **R:** Manual construction in a .docx or .xlsx using the extraction data

---

## PRISMA 2020 Checklist Compliance

The manuscript must report all 27 PRISMA 2020 items. Key items by section:

### Title (#1)
- Include "systematic review" and/or "meta-analysis" in the title

### Abstract (#2)
- Structured abstract following PRISMA-A checklist
- Include: objectives, eligibility criteria, information sources, risk of bias assessment, synthesis methods, results (with effect estimates and certainty), and conclusions

### Introduction (#3–4)
- Rationale for the review
- Explicit research question (PICO/PICOTS)

### Methods (#5–13)
- Eligibility criteria
- Information sources (databases with dates)
- Search strategy (full strategy for at least one database)
- Selection process (screening stages, number of reviewers, conflict resolution)
- Data collection process
- Data items (outcomes and other variables)
- Study risk of bias assessment (tool, process)
- Effect measures
- Synthesis methods (model, heterogeneity assessment, subgroup/sensitivity analyses)
- Reporting bias assessment (if applicable)
- Certainty assessment (GRADE)

### Results (#14–23)
- Study selection (PRISMA flow diagram)
- Study characteristics (summary table)
- Risk of bias within studies (table + figure)
- Results of individual studies
- Results of syntheses (forest plots)
- Reporting biases (funnel plots if applicable)
- Certainty of evidence (SoF table)

### Discussion (#24–26)
- Summary of evidence (key findings with certainty)
- Limitations of the review (methodological, not just of included studies)
- Implications for practice and research (avoid specific recommendations)

### Other (#27)
- Registration and protocol information
- Funding
- Competing interests
- Data availability

---

## Manuscript Structure Template

### Methods section order
1. Protocol and registration
2. Eligibility criteria
3. Information sources and search strategy
4. Study selection
5. Data extraction
6. Risk of bias assessment
7. Data synthesis and statistical analysis
8. Subgroup and sensitivity analyses
9. Publication bias assessment
10. Certainty of evidence (GRADE)

### Results section order
1. Study selection (PRISMA flow diagram + κ values)
2. Study characteristics (Table 1: summary of included studies)
3. Risk of bias (Table 2 or Figure: traffic light/summary)
4. Outcome 1: narrative + forest plot + heterogeneity + GRADE
5. Outcome 2: same structure
6. Subgroup analyses (if performed)
7. Sensitivity analyses
8. Publication bias (funnel plot + test results)
9. Summary of Findings table

### Supplementary materials
- Full search strategies for all databases
- List of excluded studies with reasons (at full-text stage)
- PRISMA 2020 checklist with page numbers
- Complete data extraction table
- Detailed GRADE evidence profiles

---

## Common Reporting Errors

| Error | Correction |
|---|---|
| Vote-counting: "4 of 6 studies found significant effects" | Report direction and magnitude: "4 studies favored intervention (MD range: −3.2 to −1.1)" |
| Reporting p-values as primary evidence | Report effect sizes with CIs; discuss clinical significance |
| Confusing certainty with effect magnitude | "High certainty" means confidence in the estimate, not that the effect is large |
| Missing PRISMA flow diagram | Always include — mandatory under PRISMA 2020 |
| No GRADE assessment | GRADE is expected for intervention reviews in most journals |
| Search strategy not provided | Full strategy for at least one database in methods or supplement |
| No protocol registration mentioned | Report registration number or state "not registered" with justification |
| Conclusions exceed evidence | Do not make treatment recommendations; state findings objectively |
| GRADE language mismatch | Use calibrated language: "reduces" (High), "probably reduces" (Moderate), "may reduce" (Low), "very uncertain" (Very low) |
| Only relative effects reported | Always include absolute effects (per 1000) in SoF tables for dichotomous outcomes |
| "No effect" from imprecise evidence | Distinguish "no evidence of effect" (insufficient data) from "evidence of no effect" (precise null result). Use: "the evidence is uncertain about..." |
| Inconsistent interpretation across outcomes | Apply identical criteria to all outcomes — same CI pattern must receive same interpretation |
| Methods-results inconsistency | Verify that the methods described (model, effect measure, subgroups) match what was actually done in the analysis. Document all deviations in "Differences between protocol and review" |
| Absolute risks don't match forest plot | Verify that proportions reported in text (e.g., "100% vs 25%") match the events/totals visible in the forest plot. Recalculate if needed |
| Subgroup conclusions without interaction test | Never conclude a subgroup effect based on individual subgroup significance. Report the formal test for subgroup differences (interaction p-value) |
| Post-hoc subgroups presented as pre-specified | All post-hoc analyses must be clearly labeled as such, with explicit acknowledgment of exploratory nature and increased Type I error risk |

---

## Transparency & Output Requirements

### Required output files

1. **`outputs/07_GRADE_SoF_YYYY-MM-DD.xlsx`** — GRADE evidence profiles and SoF tables
2. **`outputs/07_PRISMA_checklist_YYYY-MM-DD.xlsx`** — completed PRISMA 2020 checklist with page numbers

### GRADE Transparency

Every GRADE downgrade/upgrade decision must include:
| Outcome | Domain | Rating change | Specific rationale | Evidence |
|---------|--------|---------------|-------------------|----------|

Example:
```
Outcome: Motor function (UPDRS-III)
Domain: Inconsistency
Rating: Downgraded by 1 (-1 serious)
Rationale: I² = 72%, prediction interval crosses null (-8.5 to +1.2)
Evidence: See forest plot Figure 3 and heterogeneity statistics in outputs/06_meta_analysis_results.md
```

### Supplementary Materials Checklist

The following must be available as supplementary materials with the manuscript:
- Complete search strategies for all databases
- List of excluded studies at full-text stage with reasons and DOI links
- Complete data extraction spreadsheet
- Full-text access log
- R code for all analyses
- PRISMA 2020 checklist
- Audit summary report (Phase 8)

### AI Disclosure in Manuscript

Include in the Methods section:
```
This systematic review was conducted with AI assistance (Claude, Anthropic)
for the following tasks: [specify]. All AI-assisted outputs were independently
verified by human reviewers. Complete audit trail available in supplementary
materials.
```

---

## Deliverable Checklist

```
Phase 7 checklist:
□ GRADE assessment completed for each outcome
□ Summary of Findings table created
□ GRADE evidence profiles prepared (detailed version)
□ Every GRADE judgment includes specific rationale and evidence
□ PRISMA 2020 checklist completed with page/section numbers
□ Manuscript follows standard SR structure
□ All forest plots and funnel plots included as figures
□ RoB figures included
□ PRISMA flow diagram included
□ Search strategy in supplement
□ Excluded studies list in supplement (with DOI links)
□ Limitations discussed (review-level, not just study-level)
□ Conclusions do not exceed the evidence
□ Registration number reported
□ No vote-counting in results
□ AI assistance disclosed in methods section
□ Output files generated: 07_GRADE_SoF.xlsx + 07_PRISMA_checklist.xlsx
□ Audit summary completed (Phase 8)
□ All supplementary materials prepared
```
