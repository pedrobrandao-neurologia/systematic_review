# Phase 1: Research Question & Protocol Development

## Contents
- Choosing a framework
- Structuring the PICO/PICOTS
- Defining eligibility criteria
- Writing the protocol
- Registering the protocol

---

## Choosing a Framework

Select based on review type:

| Review type | Framework | Components |
|---|---|---|
| Therapy/intervention | PICO or PICOTS | Population, Intervention, Comparator, Outcome [, Time, Type of study, Setting] |
| Qualitative | SPIDER | Sample, Phenomenon of Interest, Design, Evaluation, Research Type |
| Prevalence/incidence | CoCoPop | Condition, Context, Population |
| Diagnostic accuracy | PIRD | Population, Index test, Reference standard, Diagnosis |
| Etiology/risk | PECO | Population, Exposure, Comparator, Outcome |
| Prognosis | PIF | Population, Index prognostic factor, Follow-up/outcomes |

**Default to PICO/PICOTS** unless the review clearly fits another type. PICOTS is preferred for its additional granularity.

---

## Structuring the PICOTS

When helping the user define their PICOTS, produce a structured table:

```
| Element    | Definition                          | Example                              |
|------------|-------------------------------------|--------------------------------------|
| P          | [specific population]               | Adults (≥18y) with Parkinson's disease |
| I          | [intervention/exposure]             | Deep brain stimulation (STN-DBS)     |
| C          | [comparator]                        | Best medical therapy alone           |
| O          | [primary + secondary outcomes]      | UPDRS-III, quality of life (PDQ-39)  |
| T          | [timeframe]                         | ≥12 months follow-up                 |
| T          | [study types]                       | RCTs and prospective cohort studies  |
| S          | [setting]                           | Any clinical setting                 |
```

**Common pitfalls:**
- P too narrow → limits generalizability and yields empty reviews
- P too broad → unmanageable heterogeneity
- O not pre-specified → selective outcome reporting risk
- C absent → limits the review to single-arm data (acceptable for prevalence/incidence reviews)

---

## Defining Eligibility Criteria

Structure as two separate lists. **Exclusion criteria must not be the inverse of inclusion criteria.**

### Inclusion criteria
- Population: [derived from P]
- Intervention/exposure: [derived from I]
- Comparator: [derived from C, if applicable]
- Outcomes: [studies must report at least one pre-specified outcome]
- Study design: [derived from T — specify minimum level of evidence]
- Language: [recommend no restriction per Cochrane; if restricted, justify]
- Publication period: [if applicable, justify]
- Publication status: [include unpublished/gray literature if feasible]

### Exclusion criteria
- Study types to exclude: case reports, case series (<5 participants), narrative reviews, editorials, letters, conference abstracts without full data
- Specific clinical exclusions: [e.g., studies including only pediatric populations if P specifies adults]
- Methodological exclusions: [e.g., studies without a control group if C is required]

**Important:** If inclusion criteria specify RCTs only, do NOT list "exclusion of observational studies" — that is redundant.

---

## Writing the Protocol

Follow PRISMA-P (Preferred Reporting Items for Systematic Review and Meta-Analysis Protocols) structure:

### Protocol sections

1. **Administrative information**
   - Title (include "systematic review" and/or "meta-analysis")
   - Registration (PROSPERO ID or equivalent)
   - Authors and contributions
   - Funding/support
   - Conflicts of interest

2. **Introduction**
   - Rationale (what gap exists in the evidence)
   - Research question (structured PICO/PICOTS)
   - Objectives

3. **Methods**
   - Eligibility criteria (inclusion/exclusion)
   - Information sources (databases, gray literature, date range)
   - Search strategy (draft for at least one database)
   - Study selection process (screening stages, number of reviewers, conflict resolution)
   - Data extraction process (items to extract, tools, pilot plan)
   - Risk of bias assessment (tool selection, domains, number of reviewers)
   - Data synthesis (narrative, meta-analysis criteria, effect measures, model selection rationale)
   - Subgroup analyses (pre-specified, based on clinical/methodological rationale)
   - Sensitivity analyses (planned a priori)
   - Assessment of certainty (GRADE framework)
   - Meta-bias assessment (publication bias methods if ≥10 studies expected)

### Protocol as .docx

When creating the protocol document, use the docx skill. Structure with proper Heading 1/2/3 styles for TOC generation. Include:
- PRISMA-P checklist as an appendix
- Draft search strategy for at least one database
- Draft data extraction form fields

---

## Registering the Protocol

### Platform selection

| Platform | Focus | Cost | Key feature |
|---|---|---|---|
| PROSPERO | Health-related reviews | Free | Most widely recognized, indexed in MEDLINE |
| OSF Registries | Interdisciplinary | Free | Flexible, supports pre-registration |
| Research Registry | Health/medicine | Free | Unique registration number (UIN) |
| INPLASY | All fields | Free | DOI assigned, fast processing |

**Recommendation:** Use PROSPERO for health/medical reviews. Register BEFORE starting the search. Record the registration number in the manuscript.

### What to include in registration
- Structured research question
- Search strategy overview
- Eligibility criteria
- Planned data extraction items
- Quality assessment tool
- Planned synthesis method
- Primary and secondary outcomes
- Expected start and completion dates

---

## Transparency & Output Requirements

### Required output file: `outputs/01_PICO_protocol_YYYY-MM-DD.md`

This file must document every decision made during protocol development, including:
- The PICO/PICOTS table with rationale for each element
- Eligibility criteria with justification for each criterion
- Decision log explaining framework choice, review type, and any scope changes
- Protocol registration details with direct URL link

### AI Assistance Disclosure

If Claude assisted in protocol development, document:
- Which elements Claude suggested vs. which the researcher defined
- Any modifications made to Claude's suggestions
- Rationale for accepting or rejecting suggestions

---

## Deliverable Checklist

```
Phase 1 checklist:
□ Research question formulated using appropriate framework
□ PICOTS table completed
□ Inclusion and exclusion criteria defined (non-redundant)
□ Review type identified (effectiveness, diagnostic, prognostic, etc.)
□ Protocol drafted following PRISMA-P
□ Protocol registered (PROSPERO or equivalent)
□ Registration number recorded
□ Output file generated: outputs/01_PICO_protocol_YYYY-MM-DD.md
□ Decision log included with rationale for all choices
□ AI assistance documented (if applicable)
```
