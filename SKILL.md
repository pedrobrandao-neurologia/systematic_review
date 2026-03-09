---
name: systematic-review
description: "Guides the complete workflow for conducting systematic reviews and meta-analyses in medical/health research, following PRISMA 2020, Cochrane Handbook, and GRADE standards. Use this skill whenever the user mentions: 'systematic review', 'meta-analysis', 'PRISMA', 'PROSPERO', 'forest plot', 'funnel plot', 'risk of bias', 'data extraction form', 'search strategy', 'screening', 'PICO question', 'GRADE assessment', 'heterogeneity', 'evidence synthesis', or any task related to planning, conducting, reporting, or appraising a systematic review or meta-analysis. Also trigger when the user asks to build search strategies for databases (PubMed, Embase, Cochrane), create data extraction templates, generate PRISMA flow diagrams, write review protocols, assess study quality, perform meta-analytic calculations, or produce summary of findings tables. This skill covers the entire pipeline from research question formulation through final manuscript preparation."
---

# Systematic Review & Meta-Analysis Skill

## How This Skill Works

This skill orchestrates the full pipeline for medical systematic reviews and meta-analyses. It follows PRISMA 2020 guidelines, the Cochrane Handbook for Systematic Reviews of Interventions, and the GRADE framework.

**Three layers:**
1. **This file** — workflow overview, phase identification, decision logic
2. **Reference files** — detailed guidance per phase (loaded on demand)
3. **Templates & scripts** — reusable assets (PRISMA diagrams, extraction forms, R scripts)

**Always read this file first, then load the relevant reference file for the current phase.**

---

## Quick Reference

| Phase | Guide | Key Deliverable |
|-------|-------|-----------------|
| 1. Research question | [references/01_question_protocol.md](references/01_question_protocol.md) | PICO/PICOTS + Protocol |
| 2. Search strategy | [references/02_search_strategy.md](references/02_search_strategy.md) | Database-specific searches |
| 3. Screening | [references/03_screening.md](references/03_screening.md) | PRISMA flow diagram |
| 4. Data extraction | [references/04_data_extraction.md](references/04_data_extraction.md) | Extraction spreadsheet |
| 5. Quality assessment | [references/05_quality_assessment.md](references/05_quality_assessment.md) | RoB tables/figures |
| 6. Data synthesis | [references/06_data_synthesis.md](references/06_data_synthesis.md) | Forest/funnel plots, narrative |
| 7. GRADE & reporting | [references/07_grade_reporting.md](references/07_grade_reporting.md) | SoF tables, manuscript sections |

---

## Step 0: Identify Where the User Is

Before doing anything, determine which phase the user needs help with. Users rarely start from scratch — they may need help at any point.

**Phase detection cues:**

| User says... | Phase |
|---|---|
| "I want to do a systematic review on X" | Phase 1 |
| "Help me build a search strategy" / "PubMed search" | Phase 2 |
| "I have X records to screen" / "PRISMA diagram" | Phase 3 |
| "I need a data extraction form" / "how to extract data" | Phase 4 |
| "risk of bias" / "quality assessment" / "RoB2" / "NOS" | Phase 5 |
| "meta-analysis" / "forest plot" / "heterogeneity" / "I²" | Phase 6 |
| "GRADE" / "certainty of evidence" / "write the results" | Phase 7 |

If unclear, ask which phase they're in before proceeding.

---

## Step 1: Research Question & Protocol

Read [references/01_question_protocol.md](references/01_question_protocol.md).

**Key decisions:**
- Framework: PICO (therapy/intervention), PICOTS (detailed), SPIDER (qualitative), CoCoPop (prevalence)
- Review type: effectiveness, diagnostic accuracy, prognostic, prevalence, etiology
- Registration: PROSPERO, OSF, or Research Registry

**Deliverables:** Structured PICO table, eligibility criteria, draft protocol.

---

## Step 2: Search Strategy

Read [references/02_search_strategy.md](references/02_search_strategy.md).

**Key decisions:**
- Minimum 3 databases (MEDLINE/PubMed, Embase, CENTRAL recommended)
- Gray literature sources (ClinicalTrials.gov, ICTRP, conference proceedings)
- Language restrictions (Cochrane recommends no language restriction)

**Deliverables:** Database-specific search strings with MeSH/Emtree terms, Boolean operators, and filters.

---

## Step 3: Screening

Read [references/03_screening.md](references/03_screening.md).

**Key decisions:**
- Screening tool (Rayyan, Covidence, ASReview)
- Pilot screening sample size
- Conflict resolution method (consensus vs. third reviewer)

**Deliverables:** PRISMA 2020 flow diagram (use templates in `templates/`), inter-rater reliability (Cohen's κ).

**PRISMA templates available:**
- `templates/PRISMA_2020_flow_diagram_new_SRs_v1.docx` — New SR, databases only
- `templates/PRISMA_2020_flow_diagram_new_SRs_v2.docx` — New SR, databases + other methods
- `templates/PRISMA_2020_flow_diagram_updated_SRs_v1.docx` — Updated SR, databases only
- `templates/PRISMA_2020_flow_diagram_updated_SRs_v2.docx` — Updated SR, databases + other methods

---

## Step 4: Data Extraction

Read [references/04_data_extraction.md](references/04_data_extraction.md).

**Key decisions:**
- Extraction performed in duplicate
- Follow-up timepoints (all available vs. specific)
- Handling of medians/ranges (convert using Wan et al., 2014 method)

**Deliverables:** Standardized extraction spreadsheet (.xlsx), pilot-tested with 2–3 studies.

---

## Step 5: Quality Assessment

Read [references/05_quality_assessment.md](references/05_quality_assessment.md).

**Tool selection by study design:**

| Study design | Primary tool | Alternative |
|---|---|---|
| RCTs | RoB 2 (Cochrane) | Jadad Scale |
| Non-randomized interventions | ROBINS-I | MINORS |
| Non-randomized exposures | ROBINS-E | Newcastle-Ottawa Scale |
| Diagnostic accuracy | QUADAS-2 | — |
| Prognostic studies | QUIPS | — |
| Systematic reviews | AMSTAR 2 | ROBIS |
| Prevalence studies | JBI Checklist | — |

**Deliverables:** RoB summary table, traffic-light figure, domain-level assessments.

---

## Step 6: Data Synthesis

Read [references/06_data_synthesis.md](references/06_data_synthesis.md).

**Decision tree:**

```
Are studies sufficiently homogeneous in PICO elements?
├─ No → No synthesis (describe individual studies)
├─ Yes → Are outcome data in comparable formats?
│   ├─ No → Narrative synthesis (SWiM guidelines)
│   └─ Yes → Meta-analysis feasible
│       ├─ Dichotomous → RR, OR, or RD
│       └─ Continuous → MD (same scale) or SMD (different scales)
│           ├─ Low expected heterogeneity → Fixed-effect model
│           └─ High expected heterogeneity → Random-effects model
```

**Deliverables:** Forest plots, funnel plots (if ≥10 studies), heterogeneity statistics (I², Q, τ²), subgroup/sensitivity analyses.

---

## Step 7: GRADE & Reporting

Read [references/07_grade_reporting.md](references/07_grade_reporting.md).

**GRADE domains:** Risk of bias, inconsistency, indirectness, imprecision, publication bias.

**Certainty levels:** High → Moderate → Low → Very low.

**Deliverables:** Summary of Findings (SoF) table, GRADE evidence profile, manuscript sections following PRISMA 2020 checklist.

---

## Output Formats

This skill can produce deliverables in multiple formats depending on the task:

| Deliverable | Format | Tool/Skill |
|---|---|---|
| Protocol document | .docx | Use docx skill |
| Search strategy report | .docx or text | Use docx skill if formal |
| PRISMA flow diagram | .docx (template) or .html (interactive) | Templates provided |
| Data extraction form | .xlsx | Use xlsx skill |
| RoB figures | .html (React) or .png | Create as artifact |
| Forest/funnel plots | R script + .png | R with `meta`/`metafor` packages |
| SoF/GRADE tables | .docx or .html | Use docx skill |
| Full manuscript sections | .docx | Use docx skill |

---

## R Packages for Meta-Analysis

When generating R code for meta-analyses, use these packages:

```r
# Core meta-analysis
library(meta)        # metabin(), metacont(), metaprop(), forest(), funnel()
library(metafor)     # rma(), rma.mv(), funnel(), forest()

# Diagnostic accuracy
library(mada)        # reitsma(), SROCellipse()

# Risk of bias visualization
library(robvis)      # rob_summary(), rob_traffic_light()

# Publication bias
library(metafor)     # regtest() for Egger's, trimfill()

# Data transformation
library(esc)         # effect size conversion
library(estmeansd)   # median/IQR to mean/SD conversion (Wan et al.)
```

---

## Key Principles

**Transparency over completeness.** Document every decision, deviation from protocol, and reason for exclusion. A transparent review with limitations acknowledged is more valuable than an opaque one.

**Two reviewers minimum.** Screening, extraction, and quality assessment must be performed independently by at least two reviewers. Document inter-rater reliability.

**Pre-registration.** Register the protocol before starting the search. Any post-hoc changes must be documented and justified.

**PRISMA 2020 compliance.** Use the 27-item checklist for reporting. The flow diagram is mandatory.

**GRADE for certainty.** High certainty ≠ strong effect. It means confidence in the estimate, regardless of direction or magnitude.

**Never vote-count.** Do not summarize results by counting statistically significant studies. Report direction and magnitude of effects.

---

## Dependencies

- **R** (≥ 4.0) with packages: `meta`, `metafor`, `robvis`, `mada`, `esc`, `dmetar`
- **docx skill** — for protocol, manuscript, and table generation
- **xlsx skill** — for data extraction forms and GRADE tables
- **pdf skill** — for reading full-text articles
- **PRISMA templates** — included in `templates/` directory
