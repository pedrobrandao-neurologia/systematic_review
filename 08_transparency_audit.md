# Phase 8: Transparency, Audit Trail & Full-Text Access Strategy

## Contents
- Audit trail framework
- Per-phase output requirements
- DOI and reference tracking
- Full-text access strategy (paywall problem)
- Limitations disclosure
- Output file naming convention

---

## Why This Phase Exists

Systematic reviews conducted with AI assistance face a unique credibility challenge: **every decision must be independently verifiable by human reviewers and peer reviewers**. This phase defines the audit trail that makes the entire process transparent, reproducible, and publishable.

**Core principle:** Claude is a tool that assists the researcher. It does NOT replace the researcher's judgment. Every output must be structured so that a third party can verify each decision against the original source material.

---

## Audit Trail Framework

### Every phase must produce a structured output file

Each phase generates a timestamped output file that documents:
1. **What was done** — the specific action taken
2. **What inputs were used** — sources, data, criteria
3. **What decisions were made** — with explicit rationale
4. **What outputs were produced** — with links to source data
5. **What limitations exist** — acknowledged honestly

### Output file naming convention

```
outputs/
├── 01_PICO_protocol_YYYY-MM-DD.md
├── 02_search_strategy_YYYY-MM-DD.md
├── 02_search_results_per_database_YYYY-MM-DD.xlsx
├── 03_screening_log_YYYY-MM-DD.xlsx
├── 03_PRISMA_flow_YYYY-MM-DD.docx
├── 04_data_extraction_YYYY-MM-DD.xlsx
├── 04_full_text_access_log_YYYY-MM-DD.md
├── 05_rob_assessment_YYYY-MM-DD.xlsx
├── 06_meta_analysis_results_YYYY-MM-DD.md
├── 06_forest_plots/
├── 06_funnel_plots/
├── 07_GRADE_SoF_YYYY-MM-DD.xlsx
├── 07_PRISMA_checklist_YYYY-MM-DD.xlsx
└── 08_audit_summary_YYYY-MM-DD.md
```

---

## Per-Phase Output Requirements

### Phase 1: Research Question & Protocol

**Output file:** `outputs/01_PICO_protocol_YYYY-MM-DD.md`

Must contain:
```markdown
## PICO/PICOTS Table
[Structured table with each element defined]

## Eligibility Criteria
### Inclusion criteria
[Numbered list]
### Exclusion criteria
[Numbered list]

## Protocol Registration
- Platform: [PROSPERO / OSF / etc.]
- Registration ID: [number]
- Registration date: [date]
- URL: [direct link]

## Decision Log
| Decision | Rationale | Date |
|----------|-----------|------|
| [e.g., chose PICO over SPIDER] | [reason] | [date] |
```

---

### Phase 2: Search Strategy

**Output file:** `outputs/02_search_strategy_YYYY-MM-DD.md`

Must contain:
```markdown
## Search Strategy Report

### Database: [name]
- Platform: [e.g., PubMed, Ovid]
- Date searched: [YYYY-MM-DD]
- Complete search string:
  [full string, line by line]
- Results: [n records]
- Filters applied: [list or "none"]

[Repeat for each database]

### Gray Literature Sources
| Source | Date searched | Search terms | Results |
|--------|--------------|--------------|---------|
| ClinicalTrials.gov | YYYY-MM-DD | [terms] | n |

### Total Records
| Database | Records |
|----------|---------|
| PubMed   | n       |
| Embase   | n       |
| CENTRAL  | n       |
| Other    | n       |
| **Total before dedup** | **N** |

### Sensitivity Check
Known relevant studies checked against search results:
| Study (Author, Year) | DOI | Found? |
|----------------------|-----|--------|
| [reference] | [DOI link] | Yes/No |
```

---

### Phase 3: Screening

**Output file:** `outputs/03_screening_log_YYYY-MM-DD.xlsx`

Must contain sheets:

**Sheet 1: Title/Abstract Screening**
| # | Author(s) | Year | Title | DOI | Source DB | Decision (R1) | Decision (R2) | Final | Exclusion Reason |
|---|-----------|------|-------|-----|-----------|----------------|----------------|-------|------------------|

**Sheet 2: Full-Text Screening**
| # | Author(s) | Year | Title | DOI | Full-text obtained? | Source | Decision (R1) | Decision (R2) | Final | Exclusion Reason |
|---|-----------|------|-------|-----|---------------------|--------|----------------|----------------|-------|------------------|

**Sheet 3: Screening Statistics**
| Metric | Title/Abstract | Full-Text |
|--------|---------------|-----------|
| Total screened | n | n |
| Included | n | n |
| Excluded | n | n |
| Conflicts | n | n |
| Cohen's κ | value | value |

**Critical:** Every article in the screening log must have a DOI link. If no DOI exists, provide the PubMed URL (PMID link) or the most direct URL to the original source.

---

### Phase 4: Data Extraction

**Output file:** `outputs/04_data_extraction_YYYY-MM-DD.xlsx`

Every row must include:
| Field | Requirement |
|-------|-------------|
| Study ID | First author + year |
| Full reference | Complete citation |
| **DOI** | `https://doi.org/10.xxxx/xxxxx` — **MANDATORY** |
| **PMID** | PubMed ID if available |
| **Full-text source** | How the full text was accessed (see Full-Text Access Strategy below) |
| **Data source location** | Page number, table number, or figure from which each data point was extracted |

**Additional output file:** `outputs/04_full_text_access_log_YYYY-MM-DD.md`

```markdown
## Full-Text Access Log

| # | Study ID | DOI | PMID | Access Method | Access Date | Status |
|---|----------|-----|------|---------------|-------------|--------|
| 1 | Smith 2023 | https://doi.org/10.1000/xyz | 12345678 | Open Access (PubMed Central) | 2024-01-15 | ✅ Full text obtained |
| 2 | Jones 2022 | https://doi.org/10.1000/abc | 23456789 | Institutional access | 2024-01-15 | ✅ Full text obtained |
| 3 | Lee 2021 | https://doi.org/10.1000/def | 34567890 | Author contact | 2024-01-20 | ✅ Preprint received |
| 4 | Chen 2020 | https://doi.org/10.1000/ghi | 45678901 | Not available | — | ❌ Excluded (full text unavailable) |

### Summary
- Total studies requiring full text: N
- Successfully obtained: n (%)
- Open access: n
- Institutional access: n
- Author contact: n
- Preprint/repository: n
- Not obtained: n (listed as exclusion in PRISMA diagram)
```

---

### Phase 5: Quality Assessment

**Output file:** `outputs/05_rob_assessment_YYYY-MM-DD.xlsx`

Every assessment must link back to the source:
| Study ID | DOI | Domain | Judgment | Supporting Quote/Evidence | Page/Section |
|----------|-----|--------|----------|--------------------------|-------------|

---

### Phase 6: Data Synthesis

**Output file:** `outputs/06_meta_analysis_results_YYYY-MM-DD.md`

```markdown
## Meta-Analysis Results

### Outcome: [name]

#### Studies Included in This Analysis
| # | Study ID | DOI | n (Int) | n (Ctrl) | Effect | 95% CI | Weight |
|---|----------|-----|---------|----------|--------|--------|--------|
| 1 | Smith 2023 | [DOI link] | 50 | 48 | 0.75 | 0.55–1.02 | 15.3% |
[...]

#### Pooled Estimate
- Effect: [value] (95% CI: [lower]–[upper])
- Model: [Fixed/Random-effects]
- Tau method: [DL/REML/PM]

#### Heterogeneity
- I² = X% (95% CI: X%–X%)
- τ² = X
- Q = X (df = X, p = X)
- Prediction interval: [lower]–[upper]

#### Sensitivity Analyses
[Results with explicit statement of what changed and what didn't]

#### Data Verification Checklist
- [ ] All data points traceable to source article (DOI + page/table)
- [ ] Data extraction verified by second reviewer
- [ ] Data conversions documented (if any)
- [ ] R code saved and reproducible
```

---

### Phase 7: GRADE & Reporting

**Output file:** `outputs/07_GRADE_SoF_YYYY-MM-DD.xlsx`

Each GRADE judgment must include:
| Outcome | Domain | Rating | Rationale | Supporting Evidence |
|---------|--------|--------|-----------|---------------------|

---

## DOI and Reference Tracking Requirements

### Mandatory DOI for All References

**Every article referenced in any output file must include a clickable DOI link.**

Format: `https://doi.org/10.xxxx/xxxxx`

When DOI is not available (rare):
1. Provide PMID link: `https://pubmed.ncbi.nlm.nih.gov/XXXXXXXX/`
2. If no PMID either, provide the most direct URL to the source
3. If no URL exists (e.g., conference abstract), document: source, conference name, date, abstract number

### How to Obtain DOIs

Using the PubMed MCP tool:
1. `search_articles` — returns PMIDs for articles matching the query
2. `get_article_metadata` — returns DOI, title, authors, abstract, journal, publication date
3. `convert_article_ids` — converts between PMID, PMCID, and DOI

### Reference Format in All Output Files

Every study citation must follow this pattern:

```
Author(s) (Year). Title. Journal, Volume(Issue), Pages. DOI: https://doi.org/10.xxxx/xxxxx
```

Example:
```
Sterne JAC, Savović J, Page MJ, et al. (2019). RoB 2: a revised tool for assessing
risk of bias in randomised trials. BMJ, 366, l4898. DOI: https://doi.org/10.1136/bmj.l4898
```

---

## Full-Text Access Strategy (The Paywall Problem)

### The Honest Truth

**Claude cannot bypass paywalls.** This is a fundamental limitation that must be transparently disclosed. Here is how this systematic review workflow handles it:

### What Claude CAN Access

| Source | What's available | Tool |
|--------|-----------------|------|
| PubMed abstracts | Title, authors, abstract, MeSH terms, DOI, publication details | `mcp__PubMed__search_articles`, `mcp__PubMed__get_article_metadata` |
| PubMed Central (PMC) full text | Complete article text for open-access articles | `mcp__PubMed__get_full_text_article` |
| ClinicalTrials.gov | Trial protocols, results, endpoints | `mcp__Clinical_Trials__*` tools |
| Preprints (medRxiv, bioRxiv) | Full text if deposited as preprint | via URL fetch |

### What Claude CANNOT Access

- Articles behind publisher paywalls (Elsevier, Wiley, Springer, etc.)
- Articles requiring institutional login
- Articles not in PubMed Central

### The Workflow Solution

```
Step 1: IDENTIFICATION (Claude can do this)
├── Search PubMed, ClinicalTrials.gov via MCP tools
├── Retrieve abstracts, metadata, and DOIs for all results
└── Generate complete reference list with DOI links

Step 2: SCREENING — Title/Abstract (Claude can assist)
├── Claude reads abstracts via PubMed MCP
├── Claude applies eligibility criteria to each abstract
├── Claude generates screening decision log with rationale
└── Human researcher verifies and adjudicates

Step 3: FULL-TEXT RETRIEVAL (Human researcher must do this)
├── Claude generates a list of articles needing full text with DOI links
├── Human obtains PDFs via:
│   ├── Institutional library access
│   ├── Interlibrary loan
│   ├── Author contact
│   ├── Legal preprint/repository versions
│   └── Open access (Claude can retrieve PMC articles)
└── Human places PDFs in a designated folder

Step 4: FULL-TEXT SCREENING (Claude can assist after PDFs provided)
├── Human provides PDFs to Claude (pdf skill)
├── Claude reads each PDF and applies eligibility criteria
├── Claude generates full-text screening log with exclusion reasons
└── Human researcher verifies decisions

Step 5: DATA EXTRACTION (Claude can assist after PDFs provided)
├── Claude reads each included study's PDF
├── Claude extracts data into structured spreadsheet
├── Claude documents the page/table/figure for each data point
├── Human researcher verifies extraction against source
└── Discrepancies are resolved

Step 6: META-ANALYSIS (Claude can do this independently)
├── Once data is in the spreadsheet, Claude works with NUMBERS
├── Statistical analysis does not require re-reading articles
├── Claude generates R code, runs analysis, produces plots
└── All calculations are transparent and reproducible
```

### Critical Distinction: Data Extraction vs. Statistical Analysis

**For meta-analysis, Claude needs NUMBERS, not full articles.**

Once the data extraction spreadsheet is complete (with verified n, mean, SD, events, totals, etc.), the statistical analysis is purely mathematical:

```
Extracted data (spreadsheet) → R code → Forest plots, pooled estimates, heterogeneity
```

This is the same workflow as any statistician performing meta-analysis — they work from the extraction spreadsheet, not from re-reading every article.

**What DOES require full-text access:**
- Full-text screening (applying eligibility criteria)
- Data extraction (finding specific numbers in tables/text)
- Quality assessment (judging risk of bias domains)
- Checking for discrepancies between abstract and full results

**What does NOT require full-text access:**
- Title/abstract screening (abstracts available via PubMed)
- Statistical pooling (works from extracted numbers)
- Forest/funnel plot generation
- Heterogeneity calculations
- GRADE assessment (works from pooled results + extraction data)

### Transparency Disclosure for Methods Section

When using this AI-assisted workflow, the manuscript methods section must include:

```markdown
### AI Assistance Disclosure

This systematic review was conducted with the assistance of Claude (Anthropic),
an AI language model, for the following tasks: [list specific tasks].

Article identification and abstract screening were performed using PubMed and
ClinicalTrials.gov APIs. Full-text articles were obtained through [institutional
access / interlibrary loan / author contact / open access] by the human reviewers.

Data extraction was performed by [Claude assisted / human reviewers] and verified
by [independent human reviewer]. All extracted data points are traceable to their
source articles via DOI links and page/table references documented in the
supplementary materials.

Statistical analyses were performed using R (version X.X) with the `meta` and
`metafor` packages. All R code is available in the supplementary materials.

[If applicable:] Articles behind paywalls that could not be accessed through
institutional subscriptions or interlibrary loan were documented in the full-text
access log (Supplementary Table X). N articles were excluded due to inability
to obtain full text, which is reported in the PRISMA flow diagram.
```

---

## Audit Summary Report

At the end of the review, generate a comprehensive audit summary:

**Output file:** `outputs/08_audit_summary_YYYY-MM-DD.md`

```markdown
# Systematic Review Audit Summary

## Review Title: [title]
## Date completed: [YYYY-MM-DD]
## Registration: [PROSPERO ID with link]

## Phase Completion Log

| Phase | Started | Completed | Output File | Verified By |
|-------|---------|-----------|-------------|-------------|
| 1. Protocol | YYYY-MM-DD | YYYY-MM-DD | 01_PICO_protocol.md | [initials] |
| 2. Search | YYYY-MM-DD | YYYY-MM-DD | 02_search_strategy.md | [initials] |
| 3. Screening | YYYY-MM-DD | YYYY-MM-DD | 03_screening_log.xlsx | [initials] |
| 4. Extraction | YYYY-MM-DD | YYYY-MM-DD | 04_data_extraction.xlsx | [initials] |
| 5. Quality | YYYY-MM-DD | YYYY-MM-DD | 05_rob_assessment.xlsx | [initials] |
| 6. Synthesis | YYYY-MM-DD | YYYY-MM-DD | 06_meta_analysis_results.md | [initials] |
| 7. Reporting | YYYY-MM-DD | YYYY-MM-DD | 07_GRADE_SoF.xlsx | [initials] |

## Article Tracking Summary

| Metric | Count |
|--------|-------|
| Total records identified | N |
| Duplicates removed | N |
| Title/abstract screened | N |
| Full-text assessed | N |
| **Included in review** | **N** |
| Included in meta-analysis | N |

## Full-Text Access Summary

| Access method | Count | % |
|---------------|-------|---|
| Open Access (PMC) | n | % |
| Institutional access | n | % |
| Author contact | n | % |
| Preprint/repository | n | % |
| Not obtained (excluded) | n | % |

## Data Integrity Checks

- [ ] All included studies have DOI or PMID links
- [ ] All extracted data points reference source page/table
- [ ] Data extraction verified by independent reviewer
- [ ] R code reproduces all reported results
- [ ] PRISMA flow diagram numbers are internally consistent
- [ ] No discrepancies between extraction spreadsheet and reported results

## AI Assistance Log

| Task | AI-assisted? | Human verified? |
|------|-------------|-----------------|
| Search strategy design | Yes/No | Yes |
| Abstract screening | Yes/No | Yes |
| Full-text screening | Yes/No | Yes |
| Data extraction | Yes/No | Yes |
| Risk of bias assessment | Yes/No | Yes |
| Statistical analysis | Yes/No | Yes |
| GRADE assessment | Yes/No | Yes |
| Manuscript drafting | Yes/No | Yes |

## Protocol Deviations

| Deviation | Rationale | Impact |
|-----------|-----------|--------|
| [describe any change from protocol] | [why] | [effect on results] |

## Limitations

[List all limitations, including those related to full-text access,
AI assistance, and methodological constraints]
```

---

## Deliverable Checklist

```
Phase 8 checklist:
□ outputs/ directory created with all phase output files
□ All articles have DOI links (or PMID/URL if no DOI)
□ Full-text access log documents how each article was obtained
□ Data extraction references specific pages/tables/figures
□ Screening logs include decisions from both reviewers
□ R code is saved and reproducible
□ AI assistance disclosed in methods section
□ Protocol deviations documented
□ Audit summary completed
□ All output files are timestamped
□ PRISMA flow diagram numbers match screening log totals
```
