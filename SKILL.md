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

| Phase | Guide | Key Deliverable | Audit Output |
|-------|-------|-----------------|--------------|
| 1. Research question | [references/01_question_protocol.md](references/01_question_protocol.md) | PICO/PICOTS + Protocol | `outputs/01_PICO_protocol.md` |
| 2. Search strategy | [references/02_search_strategy.md](references/02_search_strategy.md) | Database-specific searches | `outputs/02_search_strategy.md` |
| 3. Screening | [references/03_screening.md](references/03_screening.md) | PRISMA flow diagram | `outputs/03_screening_log.xlsx` |
| 4. Data extraction | [references/04_data_extraction.md](references/04_data_extraction.md) | Extraction spreadsheet | `outputs/04_data_extraction.xlsx` + access log |
| 5. Quality assessment | [references/05_quality_assessment.md](references/05_quality_assessment.md) | RoB tables/figures | `outputs/05_rob_assessment.xlsx` |
| 6. Data synthesis | [references/06_data_synthesis.md](references/06_data_synthesis.md) | Forest/funnel plots, narrative | `outputs/06_meta_analysis_results.md` + R code |
| 7. GRADE & reporting | [references/07_grade_reporting.md](references/07_grade_reporting.md) | SoF tables, manuscript sections | `outputs/07_GRADE_SoF.xlsx` |
| 8. Transparency & audit | [references/08_transparency_audit.md](references/08_transparency_audit.md) | Audit summary | `outputs/08_audit_summary.md` |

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
| "audit trail" / "transparency" / "DOI links" / "verify" | Phase 8 |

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
| Audit summary report | .md | Generated per Phase 8 |
| Full-text access log | .md | Documents how each article was obtained |
| AI disclosure statement | text | Included in manuscript methods |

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

## Step 8: Transparency & Audit Trail

Read [references/08_transparency_audit.md](references/08_transparency_audit.md).

**This phase is NOT optional — it runs in parallel with all other phases.**

Every phase must produce a structured, timestamped output file in the `outputs/` directory. These files constitute the audit trail that makes the review independently verifiable.

**Key requirements:**
- Every article must have a DOI link (or PMID/URL if no DOI exists)
- Every extracted data point must reference its source (page, table, figure)
- Every decision must include explicit rationale
- AI assistance must be disclosed in the manuscript
- Full-text access method must be documented for every included study
- R code must be saved and reproducible

**Deliverables:** Audit summary report, full-text access log, AI disclosure statement.

---

## Key Principles

**Transparency over completeness.** Document every decision, deviation from protocol, and reason for exclusion. A transparent review with limitations acknowledged is more valuable than an opaque one.

**Complete audit trail.** Every phase produces a structured output file. Every article has a DOI link. Every data point is traceable to its source. The entire process is independently verifiable.

**DOI for every reference.** All articles must include a clickable DOI link (`https://doi.org/...`). If no DOI exists, provide PMID link or most direct URL. No exceptions.

**Two reviewers minimum.** Screening, extraction, and quality assessment must be performed independently by at least two reviewers. Document inter-rater reliability.

**Pre-registration.** Register the protocol before starting the search. Any post-hoc changes must be documented and justified.

**PRISMA 2020 compliance.** Use the 27-item checklist for reporting. The flow diagram is mandatory.

**GRADE for certainty.** High certainty ≠ strong effect. It means confidence in the estimate, regardless of direction or magnitude.

**Never vote-count.** Do not summarize results by counting statistically significant studies. Report direction and magnitude of effects.

**AI honesty.** Claude cannot access paywalled articles. This limitation must be disclosed. The human researcher is responsible for full-text retrieval. Claude works from abstracts (via PubMed API) and from PDFs/data provided by the researcher.

**Error prevention is systematic, not optional.** Common statistical errors in meta-analyses follow recognizable patterns and are preventable through structured verification. Every phase includes explicit checks against known error patterns (see Error Prevention Framework below).

**Interpret with consistency.** Apply the same interpretive criteria to all results, regardless of whether they favor or disfavor the intervention. Pre-specify interpretation criteria before seeing results. A review's strength lies in consistent, unbiased application of pre-specified rules.

**Absence of evidence ≠ evidence of absence.** A non-significant result from a meta-analysis of few, small studies does not prove the intervention has no effect. It means the evidence is insufficient to detect an effect, if one exists. Communicate uncertainty honestly.

---

## Error Prevention Framework

**This framework runs in parallel with all phases.** It is based on the most common errors identified by Cochrane editorial quality screening teams (Kanellopoulou, Dwan & Richardson, 2025; Cochrane MECIR standards) and systematic review methodology literature.

### Category 1: Data Entry & Extraction Errors (Phases 4–6)

| Error | Detection method | Prevention |
|-------|-----------------|------------|
| **SD ↔ SE confusion** | Check if SE was accidentally entered as SD: SE = SD/√n, so SE is always smaller. A study with implausibly small "SD" relative to others likely used SE. Check if study weight is disproportionately large relative to sample size. | Verify against source article. Document which metric the study reports. Apply conversion formula: SD = SE × √n. |
| **Swapped intervention/control data** | A single study pointing in the opposite direction with extreme I² (>90%) and no clinical explanation. | Cross-check group labels against the original article. Verify that intervention and control columns match the study's arm assignments. |
| **Omitted negative sign** | A study result appears on the wrong side of the forest plot. | Verify the direction of all effect estimates against the source article, especially for scales where lower = better. |
| **Double-counting participants** | Same participants appear in multiple subgroups/timepoints in one forest plot; the pooled estimate includes all subgroups. | When multiple timepoints exist: disable the overall pooled estimate, or select one timepoint per study, or use methods for correlated data. |
| **Transcription errors** | Random spot-checks of extracted data against source articles reveal discrepancies. | Independent dual extraction. For primary outcomes, verify the study with the largest weight against its source article. Randomly verify one additional study per outcome. |

### Category 2: Analytical Errors (Phase 6)

| Error | Detection method | Prevention |
|-------|-----------------|------------|
| **Using I² to choose between fixed/random-effects model** | The methods section describes switching models based on I² thresholds (e.g., "FE if I² < 50%, RE if I² ≥ 50%"). | Choose the model a priori based on clinical reasoning: do you expect the true effect to vary across studies? If yes → random-effects. Run both as sensitivity analysis. |
| **Unit-of-analysis error: multiarm trials** | A study appears multiple times in the same forest plot with the shared control arm counted in full each time. | Combine intervention arms into a single group, or split the shared control arm (events and N) proportionally, or use methods that account for correlation. See Phase 6 for detailed guidance. |
| **Unit-of-analysis error: cluster RCTs** | Sample sizes in forest plot match raw (unadjusted) sample sizes from a cluster-randomized trial. | Adjust for clustering using ICC and average cluster size (effective sample size). Add footnote documenting the adjustment. |
| **Unit-of-analysis error: cross-over trials** | Cross-over data entered as if from a parallel-group trial. | Use paired analysis (mean difference and SE of within-person differences). If unavailable, use parallel-group data with appropriate imputation of correlation. |
| **Inappropriate SMD with single study** | SMD used when only one study measures an outcome, or when all studies use the same scale. | Use MD when all studies use the same scale. SMD is only meaningful when standardizing across different scales. Never report SMD for a single study. |
| **Subgroup analysis errors** | Post-hoc subgroups without protocol justification; interpretation based on individual subgroup significance rather than interaction test; <10 studies per subgroup. | Pre-specify subgroups in protocol. Use the formal test for subgroup differences (interaction test). Require ≥10 studies for meaningful subgroup analysis. Restrict subgroup analyses to primary outcomes. |

### Category 3: Interpretation Errors (Phase 7)

| Error | Detection method | Prevention |
|-------|-----------------|------------|
| **Over-emphasis on statistical significance** | Conclusions framed as "significant" or "not significant" without discussing effect magnitude and clinical relevance. | Report effect sizes with CIs. Discuss absolute and relative effects. Use GRADE-calibrated language. |
| **Claiming "no effect" from imprecise evidence** | Wide CI crossing null from few small studies interpreted as "evidence of no effect." | Distinguish "no evidence of effect" from "evidence of no effect." State: "the evidence is uncertain about whether..." |
| **Inconsistent interpretation across outcomes** | Same CI width/pattern interpreted as "evidence of benefit" for one outcome but "inconclusive" for another without justification. | Apply identical interpretive criteria to all outcomes. Pre-specify thresholds for clinical importance. |
| **Ignoring absolute effects** | Only relative effects (RR, OR) reported without absolute risk differences. | Always present both relative and absolute effects in SoF tables. Absolute effects make clinical relevance tangible. |
| **GRADE language mismatch** | Conclusions use language that does not match the GRADE certainty level (e.g., definitive claims with low-certainty evidence). | Use the GRADE language framework: High → "reduces/improves"; Moderate → "probably reduces"; Low → "may reduce"; Very low → "very uncertain about the effect." |

### Category 4: Protocol & Design Errors (Phase 1)

| Error | Detection method | Prevention |
|-------|-----------------|------------|
| **Vague intervention/comparator description** | Protocol does not specify dose, route, frequency, duration, or co-interventions. | Use structured description: type, dose, frequency, duration, mode of delivery, eligible providers, co-intervention rules. |
| **Outcomes not hierarchized** | No hierarchy for when a study reports multiple instruments for the same construct. | Pre-specify a hierarchy of preferred instruments per outcome domain. |
| **Outcomes used as inclusion criterion without justification** | Studies excluded because they did not report the outcome of interest, when the outcome may have been measured but not published. | Distinguish "not measured" from "not reported." Contact authors for unreported data. Justify if outcomes are used as inclusion criteria. |
| **Diluting the signal by not stratifying** | The review question is too broad, combining heterogeneous populations/doses/products without pre-specified stratification. | Define the question precisely (PICO + T). Pre-specify stratification by demographic, dose, product, or severity subgroups when the signal may be group-specific. |
| **Missing equity and consumer involvement** | Protocol lacks consideration of health equity dimensions and stakeholder engagement. | Declare whether equity will be assessed. Define affected populations. Describe consumer involvement (who, why, how, which stages). |

### Verification Workflow (Applied at Phase 6–7)

```
For every meta-analysis before finalizing:

1. VISUAL INSPECTION of forest plot:
   □ Any study pointing in the opposite direction? → Verify data entry
   □ Any study with disproportionate weight relative to sample size? → Check SD vs SE
   □ Any extreme outlier? → Investigate cause; run sensitivity analysis ± outlier
   □ Same study appearing multiple times? → Check for unit-of-analysis error
   □ I² > 90% without clinical explanation? → Check for data entry errors first

2. DATA VERIFICATION:
   □ For primary outcomes: verify the highest-weight study against source article
   □ Randomly verify 1 additional study per outcome
   □ Confirm all SD values are plausible (not SE)
   □ Confirm group labels (intervention/control) match source articles
   □ Confirm scale direction is consistent across studies

3. ANALYTICAL CHECKS:
   □ Model choice (FE/RE) was pre-specified, not based on I²
   □ Multiarm trials handled without double-counting
   □ Cluster/cross-over trials adjusted appropriately
   □ SMD used only when scales differ AND >1 study
   □ Subgroup analyses pre-specified, use interaction test, have ≥10 studies

4. INTERPRETATION CHECKS:
   □ GRADE language matches certainty level
   □ Both relative and absolute effects reported
   □ No "evidence of no effect" claims from imprecise data
   □ Consistent interpretive criteria across all outcomes
   □ Conflicts of interest in primary studies acknowledged
```

---

## Full-Text Access: What Claude Can and Cannot Do

### Claude CAN:
- Search PubMed and retrieve abstracts, metadata, and DOIs (via MCP tools)
- Read open-access full-text articles from PubMed Central (via `get_full_text_article`)
- Search ClinicalTrials.gov for trial data (via MCP tools)
- Read PDFs provided by the researcher (via pdf skill)
- Perform statistical analysis from extracted numerical data
- Generate R code for meta-analysis, forest plots, funnel plots

### Claude CANNOT:
- Access articles behind publisher paywalls
- Bypass institutional login requirements
- Substitute abstract-only reading for full-text data extraction

### The Workflow:
1. Claude identifies articles and retrieves abstracts/metadata with DOIs
2. **Human researcher obtains full-text PDFs** (institutional access, ILL, author contact, preprints)
3. Claude reads the provided PDFs and extracts data
4. Claude performs statistical analysis from the extracted data
5. All access methods and limitations are disclosed in the manuscript

---

## Dependencies

- **R** (≥ 4.0) with packages: `meta`, `metafor`, `robvis`, `mada`, `esc`, `dmetar`
- **docx skill** — for protocol, manuscript, and table generation
- **xlsx skill** — for data extraction forms and GRADE tables
- **pdf skill** — for reading full-text articles provided by the researcher
- **PRISMA templates** — included in `templates/` directory
- **PubMed MCP tools** — for article search, abstract retrieval, DOI resolution, and open-access full-text retrieval
- **Clinical Trials MCP tools** — for trial search, protocol data, and endpoint analysis
