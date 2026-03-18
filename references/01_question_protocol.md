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

## Defining Interventions and Comparators (MECIR C7)

**Imprecise description of interventions and comparators is one of the most common errors in protocols** (Cochrane quality screening). The protocol must specify:

### Intervention description

| Element | What to specify | Example |
|---------|----------------|---------|
| Type/class | Broad category and specific agent(s) | "Selective serotonin reuptake inhibitors (SSRIs): fluoxetine, sertraline, paroxetine, citalopram, escitalopram" |
| Dose/intensity | Eligible range or restrictions | "Any dose" or "≥20 mg/day fluoxetine equivalent" |
| Mode of administration | Route, delivery method | "Oral administration only" |
| Frequency and duration | Schedule, minimum treatment duration | "Daily administration for ≥8 weeks" |
| Eligible providers | Who delivers the intervention | "Prescribed by licensed physician" (or "any provider") |
| Co-interventions | What is allowed alongside the intervention | "Co-interventions permitted if equal across arms. Studies where the co-intervention is the variable of interest are excluded" |

### Comparator description

Specify explicitly:
- **Type of control:** inactive (placebo, sham, no treatment, waitlist) or active (another intervention, standard care, different dose)
- **If active comparator:** apply same level of detail as intervention description
- **Co-intervention requirement:** state whether co-interventions must be balanced across arms

### Avoiding signal dilution

**Do not formulate an overly broad question when the effect is expected to be subgroup-specific.** If the signal of interest affects a specific demographic (e.g., young males), dose range, or product variant, the question must be stratified accordingly. Analyzing the entire population dilutes the effect (Prasad, 2024).

Pre-specify stratification variables when:
- The intervention effect is known to vary by dose, product, or formulation
- Biological plausibility suggests differential effects by age, sex, or disease severity
- Safety signals are subgroup-specific (e.g., adverse events in a particular demographic)

---

## Defining Eligibility Criteria

Structure as two separate lists. **Exclusion criteria must not be the inverse of inclusion criteria.**

### Inclusion criteria
- Population: [derived from P]
- Intervention/exposure: [derived from I — with specifications from section above]
- Comparator: [derived from C, if applicable — with type of control specified]
- Outcomes: [studies must report at least one pre-specified outcome — see Outcome Hierarchization below]
- Study design: [derived from T — specify minimum level of evidence]
- Language: [recommend no restriction per Cochrane; if restricted, justify]
- Publication period: [if applicable, justify]
- Publication status: [include unpublished/gray literature if feasible]

### Exclusion criteria
- Study types to exclude: case reports, case series (<5 participants), narrative reviews, editorials, letters, conference abstracts without full data
- Specific clinical exclusions: [e.g., studies including only pediatric populations if P specifies adults]
- Methodological exclusions: [e.g., studies without a control group if C is required]

**Important:** If inclusion criteria specify RCTs only, do NOT list "exclusion of observational studies" — that is redundant.

### Outcomes as inclusion criteria: caution required

**Do NOT exclude studies solely because they did not report a specific outcome** — the outcome may have been measured but not published (selective outcome reporting). If you choose to use outcomes as an inclusion criterion:
1. Provide explicit justification for this decision
2. Distinguish between "outcome not measured" (legitimate exclusion) and "outcome not reported" (contact authors before excluding)
3. Document this decision in the protocol's decision log

---

## Outcome Definition and Hierarchization

**Inadequate outcome definition is a major source of errors in protocols** (Cochrane quality screening). Poorly defined outcomes lead to inconsistent extraction, biased selection, and unit-of-analysis problems.

### Categorization

Categorize each outcome as:
- **Critical** — essential for decision-making; must be included in the Summary of Findings (SoF) table and assessed with GRADE
- **Important** — relevant but not decisive; may be included in SoF if space permits

Include at least one **adverse event/harm** outcome among critical outcomes to ensure a balanced assessment of benefits and risks.

### Outcome specification table

For each outcome, pre-specify:

| Element | What to specify | Example |
|---------|----------------|---------|
| Domain | The construct being measured | "Depression severity" |
| Instruments | Eligible measurement tools, in order of preference | "1st: HAM-D; 2nd: MADRS; 3rd: BDI-II; 4th: PHQ-9" |
| Hierarchy rationale | Why this order of preference | "Clinician-rated scales preferred over self-report; HAM-D most widely validated" |
| Timepoints | Eligible follow-up periods with definitions | "Short-term: ≤12 weeks; Medium-term: 13–26 weeks; Long-term: >26 weeks" |
| Primary timepoint | Which timepoint is used for the main analysis | "Short-term (closest to 8 weeks)" |
| Scale direction | Higher = better or worse | "Lower scores = less depression = better" |
| Clinically meaningful difference | Minimum important difference (MID) | "≥3 points on HAM-D" |
| Data type | Continuous (mean, SD, n) or dichotomous (events, total) | "Continuous (mean change from baseline)" |

### Hierarchy of measures

When a study reports multiple instruments for the same outcome domain, the hierarchy prevents arbitrary selection:

1. Use the instrument highest in the pre-specified hierarchy
2. If the highest-ranked instrument is not reported, move to the next
3. If no pre-specified instrument is reported, use the most widely validated instrument available
4. Document which instrument was used for each study and why

### Consistency across protocol sections

Outcome names and definitions must be consistent across:
- Eligibility criteria (Section: Outcomes)
- Risk of bias assessment (which outcomes will be assessed with RoB 2)
- GRADE assessment (which outcomes will be graded)
- Summary of Findings table (which outcomes will appear)

---

## Health Equity Assessment

**All protocols should declare whether health equity will be considered** (Cochrane focused review format requirement).

### If equity WILL be assessed:

1. **Define populations experiencing inequities** relevant to the condition and intervention
   - Consider: sex/gender, age, race/ethnicity, socioeconomic status, geographic location (urban/rural), disability, education level, health insurance status
2. **Specify methods** for assessing equity (e.g., subgroup analyses by equity variables, narrative description of population representation)
3. **Describe reporting** — how equity findings will be presented (table of representation, subgroup results, discussion section)

### If equity will NOT be assessed:
- Provide explicit justification (e.g., "The intervention is not expected to have differential effects by equity-relevant variables, and insufficient data are available to support meaningful subgroup analyses")

### Equity documentation template

```
## Health Equity Assessment Plan

### Equity-relevant populations:
- [Population 1]: [Why relevant to this review]
- [Population 2]: [Why relevant to this review]

### Assessment methods:
- [ ] Subgroup analysis by [variable]
- [ ] Descriptive assessment of population representation
- [ ] Narrative discussion of equity implications

### Reporting:
- Representation table comparing expected vs observed population characteristics
- Equity considerations discussed in Discussion section
```

---

## Consumer and Stakeholder Involvement

**The protocol should document stakeholder engagement** (Cochrane focused review format requirement).

| Element | What to document |
|---------|-----------------|
| Who is involved | Patients, caregivers, clinicians, policymakers, methodologists, other researchers |
| Why they are involved | Ensure relevance of question, outcomes, and interpretation |
| In which aspects | Question formulation, outcome selection, interpretation of results, plain language summary |
| Mode of involvement | Meetings, surveys, email consultation, co-authorship |
| Level of involvement | Consultation, collaboration, or co-production |

If consumer involvement was **not** planned, state this explicitly with justification.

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
□ Question is sufficiently stratified (not diluting expected signals in heterogeneous populations)
□ Intervention described with full specificity (type, dose, frequency, duration, mode, providers, co-interventions)
□ Comparator type specified (active/inactive) with same level of detail
□ Inclusion and exclusion criteria defined (non-redundant)
□ Outcomes categorized as critical or important
□ At least one adverse event/harm outcome included as critical
□ Outcome hierarchy specified for when studies report multiple instruments per domain
□ Clinically meaningful difference (MID) defined for each primary outcome
□ Timepoints defined and classified (short/medium/long-term)
□ If outcomes used as inclusion criteria: justification provided, "not measured" vs "not reported" distinguished
□ Review type identified (effectiveness, diagnostic, prognostic, etc.)
□ Health equity assessment declared (plan or justification for not assessing)
□ Consumer/stakeholder involvement documented (who, why, how, which aspects)
□ Protocol drafted following PRISMA-P
□ Protocol registered (PROSPERO or equivalent)
□ Registration number recorded
□ Output file generated: outputs/01_PICO_protocol_YYYY-MM-DD.md
□ Decision log included with rationale for all choices
□ AI assistance documented (if applicable)
```
