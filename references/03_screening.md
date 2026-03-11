# Phase 3: Study Selection & Screening

## Contents
- Deduplication
- Title and abstract screening
- Full-text screening
- PRISMA flow diagram
- Inter-rater reliability

---

## Workflow Overview

```
Database results → Deduplication → Title/Abstract screening → Full-text screening → Included studies
                                        ↑                          ↑
                                   2 reviewers               2 reviewers
                                   (pilot first)           (document exclusion reasons)
                                        ↓                          ↓
                                   Conflicts → 3rd reviewer  Conflicts → 3rd reviewer/consensus
```

---

## Deduplication

Import all database results into a reference manager. Remove duplicates using:

1. **Automated deduplication** — Endnote, Zotero, Mendeley, or Covidence's built-in deduplication
2. **Manual verification** — check remaining near-duplicates (same authors, similar titles)

Record the number of duplicates removed for the PRISMA flow diagram.

**Tip:** Import databases in a consistent order and tag by source before deduplication. This allows reporting the number of records per database.

---

## Title and Abstract Screening

### Setup
1. Import deduplicated records into screening tool (Rayyan, Covidence, ASReview, or equivalent)
2. Configure eligibility criteria as visible reference for reviewers
3. **Pilot screening:** both reviewers independently screen the same 50–100 records
4. Discuss disagreements, calibrate interpretation of criteria
5. Proceed with independent full screening

### Decision rules
- **Include:** clearly meets eligibility criteria
- **Exclude:** clearly does NOT meet criteria
- **Maybe/Uncertain:** include for full-text review (err on inclusion at this stage)

### Screening tools comparison

| Tool | Cost | AI-assisted | Key advantage |
|---|---|---|---|
| Covidence | $289/yr+ | Yes | Full workflow integration (screen → extract → RoB) |
| Rayyan | Free (basic) | Yes | Free for basic screening, blinding feature |
| ASReview | Free (open-source) | Yes (active learning) | Prioritizes likely relevant records |
| Abstrackr | Free | Yes (predictive) | Semiautomated abstract screening |
| DistillerSR | Paid | Yes | Enterprise-level, audit trail |

---

## Full-Text Screening

### Process
1. Retrieve full-text PDFs for all records passing title/abstract screening
2. Both reviewers independently assess each full text against eligibility criteria
3. **Document specific exclusion reasons** for each excluded study
4. Resolve conflicts by discussion or third reviewer

### Exclusion reason categories (standardize for PRISMA)
- Wrong population
- Wrong intervention/exposure
- Wrong comparator
- Wrong outcome
- Wrong study design
- Duplicate/secondary publication of included study
- Insufficient data (contact authors first if feasible)
- Wrong setting/context
- Full text not available (after exhausting retrieval options)

### Retrieving full texts
1. Institutional library access
2. Interlibrary loan services
3. Author contact (within copyright compliance)
4. Preprint servers (medRxiv, bioRxiv)
5. ResearchGate / institutional repositories

---

## PRISMA 2020 Flow Diagram

### Template selection

| Scenario | Template |
|---|---|
| New review, databases only | `PRISMA_2020_flow_diagram_new_SRs_v1.docx` |
| New review, databases + other methods | `PRISMA_2020_flow_diagram_new_SRs_v2.docx` |
| Updated review, databases only | `PRISMA_2020_flow_diagram_updated_SRs_v1.docx` |
| Updated review, databases + other methods | `PRISMA_2020_flow_diagram_updated_SRs_v2.docx` |

### Required numbers for the diagram

**Identification section:**
- Records from databases (n per database)
- Records from registers (n)
- Records from other methods if v2 (websites, organizations, citation searching)
- Records removed before screening: duplicates (n), automation (n), other (n)

**Screening section:**
- Records screened (n)
- Records excluded at title/abstract (n)
- Reports sought for full-text retrieval (n)
- Reports not retrieved (n)

**Eligibility section:**
- Reports assessed for eligibility (n)
- Reports excluded with reasons (n per reason)

**Included section:**
- Studies included in review (n)
- Reports of included studies (n) — may differ if multiple publications per study

### Generating the PRISMA diagram

**Option A: Fill the .docx template**
Copy the appropriate template from `templates/`, open in Word, fill in the numbers.

**Option B: Generate programmatically as HTML/React**
Create an interactive PRISMA flow diagram artifact with the user's numbers. Use a clean flowchart layout with boxes and arrows.

**Option C: Use R package `PRISMAstatement`**
```r
library(PRISMAstatement)
prisma(found = 500, found_other = 30, no_dupes = 350,
       screened = 350, screen_exclusions = 200,
       full_text = 150, full_text_exclusions = 80,
       qualitative = 70, quantitative = 50)
```

---

## Inter-Rater Reliability

Calculate Cohen's kappa (κ) at both screening stages:

```r
# In R
library(irr)
kappa2(data.frame(reviewer1 = c(...), reviewer2 = c(...)), weight = "unweighted")
```

### Interpretation of κ

| κ value | Agreement |
|---|---|
| <0.00 | Less than chance |
| 0.01–0.20 | Slight |
| 0.21–0.40 | Fair |
| 0.41–0.60 | Moderate |
| 0.61–0.80 | Substantial |
| 0.81–1.00 | Almost perfect |

Report κ values for both title/abstract and full-text screening in the results section.

---

## Transparency & Output Requirements

### Required output file: `outputs/03_screening_log_YYYY-MM-DD.xlsx`

**Every article must be individually traceable.** The screening log must include:
- A unique sequential number for each record
- Complete citation with DOI link (`https://doi.org/...`)
- PMID link if DOI unavailable (`https://pubmed.ncbi.nlm.nih.gov/XXXXXXXX/`)
- Decision from each reviewer independently
- Final decision with rationale for any conflicts
- Specific exclusion reason (using standardized categories)

### DOI Requirement for Screening

When Claude assists with screening using PubMed MCP tools:
1. `mcp__PubMed__search_articles` returns PMIDs
2. `mcp__PubMed__get_article_metadata` returns DOIs for each PMID
3. Every entry in the screening log must have a clickable DOI

**If an article has no DOI**, use the most specific available identifier:
- PMID: `https://pubmed.ncbi.nlm.nih.gov/XXXXXXXX/`
- PMCID: `https://www.ncbi.nlm.nih.gov/pmc/articles/PMCXXXXXXX/`
- ClinicalTrials.gov: `https://clinicaltrials.gov/study/NCTXXXXXXXX`
- For gray literature: provide the most direct URL available

### AI-Assisted Screening Disclosure

If Claude performed or assisted with title/abstract screening:
```markdown
## AI Screening Disclosure
- Claude screened N abstracts using eligibility criteria defined in the protocol
- Abstracts were accessed via PubMed API (abstracts are publicly available)
- All screening decisions include explicit rationale
- Human reviewer [name] independently verified [all / a random sample of N] decisions
- Inter-rater agreement between AI and human reviewer: κ = [value]
- Conflicts resolved by [method]
```

---

## Deliverable Checklist

```
Phase 3 checklist:
□ Duplicates removed and count documented
□ Title/abstract screening completed by 2 independent reviewers
□ Pilot screening performed and calibrated
□ Full-text screening completed by 2 independent reviewers
□ Exclusion reasons documented for each full-text exclusion
□ Conflicts resolved by discussion or third reviewer
□ PRISMA 2020 flow diagram completed with all required numbers
□ Inter-rater reliability (κ) calculated for both screening stages
□ Reference lists of included studies checked for additional studies
□ Output file generated: outputs/03_screening_log_YYYY-MM-DD.xlsx
□ Every article has a DOI or PMID link
□ AI screening disclosure included (if applicable)
□ PRISMA flow diagram numbers match screening log totals
```
