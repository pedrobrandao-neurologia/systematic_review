# Phase 2: Search Strategy

## Contents
- Database selection
- Building search strings
- MeSH terms and controlled vocabulary
- Boolean operators and syntax
- Gray literature and supplementary searches
- Search documentation

---

## Database Selection

### Minimum requirement: 3 databases (Cochrane recommendation)

**Core biomedical databases:**

| Database | Platform(s) | Controlled vocabulary | Strengths |
|---|---|---|---|
| MEDLINE | PubMed (free), Ovid | MeSH | Broadest biomedical coverage |
| Embase | Ovid, embase.com | Emtree | Pharmacology, European journals, conference abstracts |
| CENTRAL | Cochrane Library | MeSH | Pre-filtered for clinical trials |

**Supplementary databases (select based on topic):**

| Database | When to use |
|---|---|
| PsycINFO | Behavioral, psychological, neuropsychological outcomes |
| CINAHL | Nursing, allied health interventions |
| LILACS | Latin American studies (important for Brazilian research) |
| Web of Science | Citation searching, multidisciplinary |
| Scopus | Citation searching, broader journal coverage |
| CNKI | Chinese-language studies |
| Google Scholar | Supplementary search, gray literature (first 200–300 results) |

### Gray literature sources

| Source | Content |
|---|---|
| ClinicalTrials.gov | Ongoing and completed trials (US registry) |
| WHO ICTRP | International trial registry portal |
| OpenGrey | European gray literature |
| ProQuest Dissertations | Theses and dissertations |
| Conference proceedings | Discipline-specific (e.g., MDS Congress, AAN) |

---

## Building Search Strings

### Step-by-step process

1. **Decompose PICO into concepts** — typically search P AND I; add O only if needed to reduce noise
2. **For each concept, list:**
   - Controlled vocabulary terms (MeSH for MEDLINE, Emtree for Embase)
   - Free-text keywords (title/abstract)
   - Synonyms, alternate spellings, abbreviations, truncations
3. **Combine within concept with OR**
4. **Combine across concepts with AND**
5. **Apply filters if needed** (study design, date, species)

### Search syntax by platform

**PubMed:**
```
("Parkinson Disease"[MeSH] OR "parkinson*"[tiab] OR "PD"[tiab])
AND
("Deep Brain Stimulation"[MeSH] OR "DBS"[tiab] OR "subthalamic stimulation"[tiab])
```
- `[MeSH]` — MeSH term
- `[tiab]` — title/abstract
- `*` — truncation
- PubMed does NOT support proximity operators

**Ovid MEDLINE:**
```
1. exp Parkinson Disease/
2. (parkinson* or PD).ti,ab.
3. 1 OR 2
4. exp Deep Brain Stimulation/
5. (DBS or "deep brain stimul*" or "subthalamic stimul*").ti,ab.
6. 4 OR 5
7. 3 AND 6
```
- `exp` — explode (includes narrower terms)
- `.ti,ab.` — title and abstract fields
- `/` — subject heading (focused)

**Embase (Ovid):**
```
1. exp Parkinson disease/
2. (parkinson* or PD).ti,ab.
3. 1 OR 2
4. exp brain depth stimulation/
5. (DBS or "deep brain stimul*" or "subthalamic stimul*").ti,ab.
6. 4 OR 5
7. 3 AND 6
```
- Emtree terms differ from MeSH — always verify controlled vocabulary per database

**Cochrane Library (CENTRAL):**
```
#1 MeSH descriptor: [Parkinson Disease] explode all trees
#2 (parkinson* OR PD):ti,ab,kw
#3 #1 OR #2
#4 MeSH descriptor: [Deep Brain Stimulation] explode all trees
#5 (DBS OR "deep brain stimul*" OR "subthalamic stimul*"):ti,ab,kw
#6 #4 OR #5
#7 #3 AND #6
```

### LILACS (BVS/iAHx syntax):
```
(mh:"Parkinson Disease" OR tw:parkinson* OR tw:PD)
AND
(mh:"Deep Brain Stimulation" OR tw:DBS OR tw:"deep brain stimul$")
```
- `mh:` — DeCS/MeSH descriptor
- `tw:` — text word (all fields)
- `$` — truncation

---

## Search Strategy Best Practices

### Do:
- Start broad, then narrow if results are unmanageable
- Review first 30 results to check relevance
- Use both controlled vocabulary AND free-text for each concept
- Include spelling variations (e.g., "randomised"/"randomized", "tumour"/"tumor")
- Consider truncation carefully (e.g., `surg*` catches surgery, surgical, surgeon)
- Test sensitivity by checking if known relevant studies are retrieved
- Run all database searches on the same day
- Save complete search history with dates

### Do NOT:
- Use quotes in PubMed unless searching an exact phrase
- Use the `-` (NOT) operator unless absolutely necessary (risk of excluding relevant studies)
- Use the `site:` operator
- Apply language filters unless justified and reported
- Rely on a single database
- Modify the search after seeing results without documenting the change

---

## Validated Filters

Use validated methodological filters sparingly and only when appropriate:

| Filter type | When to use | Source |
|---|---|---|
| RCT filter | When including only RCTs | Cochrane Highly Sensitive Search Strategy |
| Systematic review filter | When searching for prior reviews | BMC filter (Liquitay et al., 2023) |
| Diagnostic accuracy filter | For DTA reviews | Cochrane DTA filter |

**Warning:** Filters designed for one database may underperform in another. Test filter performance against known reference studies.

---

## Supplementary Search Methods

After the database search, conduct:

1. **Citation searching** — check reference lists of included studies and relevant reviews
2. **Forward citation searching** — use Web of Science or Scopus to find studies citing the included studies
3. **Contact experts** — if warranted, contact authors of included studies for unpublished data
4. **Hand-searching** — search key journals manually if coverage in databases is incomplete

Document all supplementary methods and their yield.

---

## Search Documentation

For each database, record:
- Database name and platform
- Date of search
- Complete search string (line by line)
- Number of results
- Any filters or limits applied

This must be reported in full in the manuscript (typically as a supplementary appendix) and summarized in the methods section.

---

## Deliverable Checklist

```
Phase 2 checklist:
□ ≥3 databases selected with rationale
□ Controlled vocabulary identified per database (MeSH, Emtree, DeCS)
□ Free-text terms include synonyms, truncations, and spelling variants
□ Search strings tailored to each database's syntax
□ Gray literature sources identified
□ Validated filters applied appropriately (if used)
□ Search tested against known relevant studies
□ All searches run on the same day
□ Complete search documentation saved
□ Search strategy ready for manuscript appendix
```
