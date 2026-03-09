# Systematic Review & Meta-Analysis — Claude Code Skill

**A Claude Code custom skill that guides researchers through the complete workflow for conducting systematic reviews and meta-analyses in health and medical research.**

Follows **PRISMA 2020**, the **Cochrane Handbook for Systematic Reviews of Interventions**, and the **GRADE** framework.

> **[Versao em Portugues abaixo](#revisao-sistematica--meta-analise--claude-code-skill)**

---

## Table of Contents

- [What Is a Claude Code Skill?](#what-is-a-claude-code-skill)
- [What This Skill Does](#what-this-skill-does)
- [Installation](#installation)
- [The 7 Phases](#the-7-phases)
  - [Phase 1 — Research Question & Protocol](#phase-1--research-question--protocol)
  - [Phase 2 — Search Strategy](#phase-2--search-strategy)
  - [Phase 3 — Screening & Study Selection](#phase-3--screening--study-selection)
  - [Phase 4 — Data Extraction](#phase-4--data-extraction)
  - [Phase 5 — Quality Assessment / Risk of Bias](#phase-5--quality-assessment--risk-of-bias)
  - [Phase 6 — Data Synthesis & Meta-Analysis](#phase-6--data-synthesis--meta-analysis)
  - [Phase 7 — GRADE Assessment & Reporting](#phase-7--grade-assessment--reporting)
- [Included Assets](#included-assets)
- [R Packages Used](#r-packages-used)
- [Standards & Guidelines](#standards--guidelines)
- [Example Prompts](#example-prompts)
- [Dependencies](#dependencies)
- [License](#license)

---

## What Is a Claude Code Skill?

A **Claude Code skill** is a Markdown file (`.md`) placed in a repository that instructs Claude Code how to perform a specialized task. When Claude detects that the user's request matches the skill's trigger keywords, it loads the skill file and follows its structured guidance. This skill is triggered by keywords such as *"systematic review"*, *"meta-analysis"*, *"PRISMA"*, *"PROSPERO"*, *"forest plot"*, *"risk of bias"*, *"PICO question"*, *"GRADE"*, *"heterogeneity"*, *"evidence synthesis"*, and many others.

---

## What This Skill Does

This skill covers the **entire pipeline** of a systematic review — from formulating the research question to writing the final manuscript. It operates in three layers:

1. **`SKILL.md`** — The main orchestrator: identifies which phase the user is in, provides decision logic, and delegates to phase-specific reference files.
2. **`references/`** — Seven detailed reference guides, one per phase, loaded on demand.
3. **`templates/` and `scripts/`** — Reusable assets including PRISMA 2020 flow diagram templates (`.docx`) and an R meta-analysis template script.

The skill does not simply provide generic advice — it produces **concrete deliverables**: PICO tables, database-specific search strings, PRISMA flow diagrams, data extraction spreadsheets, risk-of-bias figures, forest plots, funnel plots, GRADE Summary of Findings tables, and manuscript sections ready for journal submission.

---

## Installation

1. Clone this repository into your project or working directory.
2. Claude Code will automatically detect `SKILL.md` and load it when relevant keywords appear in your prompts.

No additional configuration is required.

---

## The 7 Phases

### Phase 1 — Research Question & Protocol

**Academic context:** Every systematic review starts with a well-defined, answerable research question. The question determines the review type, the search strategy, the eligibility criteria, and every downstream decision. An unregistered, poorly specified question is the most common source of bias in systematic reviews.

**What the skill does:**

- Helps select the appropriate framework based on the review type:
  - **PICO / PICOTS** — therapy and intervention reviews (Population, Intervention, Comparator, Outcome, Time, Study type, Setting)
  - **SPIDER** — qualitative reviews (Sample, Phenomenon of Interest, Design, Evaluation, Research type)
  - **CoCoPop** — prevalence and incidence reviews (Condition, Context, Population)
  - **PIRD** — diagnostic accuracy reviews (Population, Index test, Reference standard, Diagnosis)
  - **PECO** — etiology and risk factor reviews (Population, Exposure, Comparator, Outcome)
  - **PIF** — prognostic reviews (Population, Index prognostic factor, Follow-up/outcomes)
- Generates a structured PICOTS table with definitions and examples
- Builds non-redundant inclusion and exclusion criteria
- Drafts the full protocol following **PRISMA-P** (Preferred Reporting Items for Systematic Review and Meta-Analysis Protocols)
- Guides protocol registration on **PROSPERO**, OSF Registries, Research Registry, or INPLASY

**Deliverables:** PICOTS table, eligibility criteria list, PRISMA-P compliant protocol document, registration guidance.

---

### Phase 2 — Search Strategy

**Academic context:** The search strategy is the backbone of a systematic review. An inadequate search leads to selection bias and undermines the entire review. The Cochrane Handbook recommends searching a minimum of three databases and using both controlled vocabulary (MeSH, Emtree, DeCS) and free-text terms to maximize sensitivity.

**What the skill does:**

- Recommends databases based on the review topic (MEDLINE/PubMed, Embase, CENTRAL as core; PsycINFO, CINAHL, LILACS, Web of Science, Scopus, CNKI as supplementary)
- Builds **database-specific search strings** with proper syntax for each platform:
  - PubMed: `[MeSH]`, `[tiab]`, truncation with `*`
  - Ovid MEDLINE: `exp`, `.ti,ab.`, line-by-line numbered format
  - Embase (Ovid): Emtree terms instead of MeSH
  - Cochrane CENTRAL: `MeSH descriptor:`, `:ti,ab,kw`
  - LILACS/BVS: `mh:`, `tw:`, DeCS descriptors, `$` truncation
- Integrates validated methodological filters (Cochrane Highly Sensitive Search Strategy for RCTs, DTA filters)
- Identifies grey literature sources: ClinicalTrials.gov, WHO ICTRP, OpenGrey, ProQuest Dissertations, conference proceedings
- Plans supplementary search methods: citation searching, forward citation searching, expert contact, hand-searching
- Documents the complete search for reproducibility and manuscript appendix

**Deliverables:** Database-specific search strings, grey literature search plan, search documentation table.

---

### Phase 3 — Screening & Study Selection

**Academic context:** Screening must follow a transparent, reproducible process to minimize selection bias. PRISMA 2020 mandates a flow diagram documenting every stage of identification, screening, eligibility, and inclusion. Two independent reviewers are required at every stage.

**What the skill does:**

- Guides deduplication strategy using reference managers (Endnote, Zotero, Mendeley, Covidence)
- Structures the two-stage screening process:
  - **Title/abstract screening** with pilot calibration (50-100 records)
  - **Full-text screening** with standardized exclusion reason categories (wrong population, wrong intervention, wrong comparator, wrong outcome, wrong study design, duplicate publication, insufficient data, full text unavailable)
- Compares screening tools: Covidence, Rayyan, ASReview, Abstrackr, DistillerSR
- Generates **PRISMA 2020 flow diagrams** — four official templates are included for new/updated reviews with databases only or databases plus other methods
- Calculates **Cohen's kappa (k)** for inter-rater reliability at both screening stages, with interpretation guidelines (slight through almost perfect agreement)

**Deliverables:** PRISMA 2020 flow diagram (`.docx` template or programmatic), inter-rater reliability statistics, exclusion reason documentation.

---

### Phase 4 — Data Extraction

**Academic context:** Data extraction converts raw study information into a structured, analyzable dataset. Errors at this stage propagate directly into the meta-analysis. Extraction must be performed in duplicate, pilot-tested, and standardized.

**What the skill does:**

- Designs a multi-sheet extraction spreadsheet (`.xlsx`) with standardized fields:
  - **Study characteristics:** Study ID, country, design, setting, funding, conflicts of interest, registration, sample size
  - **Population characteristics:** N per group, age, sex, disease severity, comorbidities, loss to follow-up
  - **Intervention details:** type, dose, frequency, duration, co-interventions, compliance
  - **Outcome data:** instrument, scale direction, range, timepoint, n/mean/SD or events/total per group, effect estimates with CIs
- Handles **data conversions** for meta-analysis:
  - Median + IQR/range to mean + SD using the **Wan et al. (2014)** method via the `estmeansd` R package
  - SE to SD: `SD = SE x sqrt(n)`
  - 95% CI to SD: `SD = sqrt(n) x (upper - lower) / 3.92`
  - Percentages to events: `events = % x n / 100`
  - Kaplan-Meier curves to HR using the **Tierney et al. (2007)** method
  - Back-calculation of effect sizes from p-values using the `esc` R package
- Guides pilot testing on 3-5 representative studies
- Identifies common pitfalls: confusing SD with SE, mixing scale directions, double-counting from multiple publications, ITT vs. per-protocol, extracting conclusions instead of raw data

**Deliverables:** Standardized data extraction spreadsheet, data conversion documentation.

---

### Phase 5 — Quality Assessment / Risk of Bias

**Academic context:** The internal validity of included studies directly affects the certainty of the review's conclusions. Risk of bias (RoB) assessment is performed at the domain level — composite quality scores are explicitly discouraged by Cochrane. The choice of assessment tool depends on the study design.

**What the skill does:**

- Selects the appropriate RoB tool via a decision tree:
  - **RoB 2** (Cochrane) for RCTs — 5 domains: randomization process, deviations from interventions, missing outcome data, measurement of outcome, selection of reported result
  - **ROBINS-I** for non-randomized studies of interventions — 7 domains including confounding, selection, classification, deviations, missing data, measurement, reported result
  - **ROBINS-E** or **Newcastle-Ottawa Scale (NOS)** for non-randomized studies of exposures — NOS scores 0-9 stars across selection, comparability, and outcome/exposure
  - **QUADAS-2** for diagnostic accuracy studies — 4 domains: patient selection, index test, reference standard, flow and timing
  - **QUIPS** for prognostic studies
  - **AMSTAR 2** or **ROBIS** for umbrella reviews of systematic reviews
  - **JBI Critical Appraisal Checklist** for prevalence studies
- Generates domain-level judgments with supporting justification
- Creates publication-quality visualizations using the **`robvis`** R package:
  - **Traffic light plots** — per-study, per-domain color-coded assessment
  - **Summary bar plots** — proportion of studies at each risk level per domain
- Emphasizes that RoB must be assessed per outcome (not per study), by two independent reviewers

**Deliverables:** RoB summary table, traffic light figure, summary bar plot, domain-level justifications.

---

### Phase 6 — Data Synthesis & Meta-Analysis

**Academic context:** Meta-analysis is the statistical combination of results from two or more studies to produce a weighted pooled estimate. It increases statistical power, improves precision, and allows exploration of heterogeneity. However, pooling is only appropriate when studies are sufficiently similar in their PICO elements — otherwise, narrative synthesis following the **SWiM (Synthesis Without Meta-analysis)** guidelines is required.

**What the skill does:**

- Provides a **decision tree** for whether to pool data or use narrative synthesis
- Selects the appropriate **effect measure**:
  - *Dichotomous outcomes:* Risk Ratio (RR), Odds Ratio (OR), Risk Difference (RD)
  - *Continuous outcomes:* Mean Difference (MD) for same-scale studies, Standardized Mean Difference (SMD / Hedges' g) for different scales
  - *Time-to-event:* Hazard Ratio (HR)
  - *Diagnostic accuracy:* Sensitivity, Specificity, DOR, SROC curve, Likelihood Ratios
  - *Proportions:* logit or Freeman-Tukey transformation for prevalence/incidence
- Selects the **statistical model** with rationale:
  - **Fixed-effect model** — assumes one true effect; weights by inverse variance; appropriate when studies are very homogeneous
  - **Random-effects model** — assumes a distribution of true effects; accounts for between-study variance (tau-squared); recommended as default for most clinical meta-analyses
  - **Hartung-Knapp adjustment** for more accurate confidence intervals in random-effects models
  - **Tau-squared estimators:** DerSimonian-Laird (DL), Restricted Maximum Likelihood (REML)
- Generates **R code** for all meta-analysis types using `meta` and `metafor` packages:
  - `metabin()` for binary outcomes
  - `metacont()` for continuous outcomes
  - `metaprop()` for proportions
  - `rma()` for generic inverse-variance (pre-calculated effects, including HR)
- Creates **publication-quality forest plots** with customizable labels, prediction intervals, and heterogeneity statistics
- Assesses **heterogeneity** comprehensively:
  - **Cochran's Q test** — tests the null hypothesis of homogeneity (p < 0.10 threshold due to low power)
  - **I-squared (I2)** — proportion of variability due to heterogeneity rather than chance (0-40% low, 30-60% moderate, 50-90% substantial, 75-100% considerable)
  - **Tau-squared (tau2)** — absolute between-study variance in the random-effects model
  - **Prediction interval** — the range within which a future study's true effect would fall 95% of the time; more clinically informative than I-squared alone
- Performs **subgroup analyses** (pre-specified in the protocol) by study design, risk of bias, intervention dose, disease severity, geographic region, or follow-up duration
- Performs **sensitivity analyses:**
  - Leave-one-out analysis with `metainf()`
  - Exclusion of high risk-of-bias studies
  - Fixed-effect vs. random-effects model comparison
  - Exclusion of outliers
  - Effect measure comparison (OR vs. RR)
  - Exclusion of studies with imputed data
- Assesses **publication bias** (when >= 10 studies):
  - **Funnel plots** — visual assessment of small-study effects
  - **Egger's regression test** — for continuous outcomes
  - **Peters' test** — preferred over Egger's for binary outcomes with OR
  - **Trim-and-fill method** — estimates and imputes missing studies to produce an adjusted pooled estimate
- For reviews where meta-analysis is not appropriate, follows **SWiM guidelines**: grouping studies, reporting direction and magnitude of effects, structured tables, qualitative heterogeneity discussion — and explicitly prohibits vote-counting by statistical significance

**Deliverables:** Forest plots, funnel plots, heterogeneity statistics, subgroup and sensitivity analysis results, publication bias assessment, R scripts, narrative synthesis tables.

---

### Phase 7 — GRADE Assessment & Reporting

**Academic context:** The **GRADE framework** (Grading of Recommendations, Assessment, Development and Evaluation) rates the certainty of evidence **per outcome** across five domains. It is the international standard used by Cochrane, WHO, and most major journals. GRADE certainty reflects confidence in the estimate, not the magnitude or direction of the effect. A review can have high certainty that an intervention has no effect.

**What the skill does:**

- Applies the **GRADE framework**:
  - Starting certainty: High for RCTs, Low for observational studies
  - **Five domains that lower certainty:** risk of bias, inconsistency (high I2, prediction interval crossing null), indirectness (population/intervention/outcome mismatch), imprecision (wide CIs, optimal information size not met), publication bias
  - **Three domains that raise certainty** (observational studies only): large effect (RR >2 or <0.5), dose-response gradient, residual confounding favoring the null
  - Each domain can be rated down by -1 (serious) or -2 (very serious)
  - **Final levels:** High, Moderate, Low, Very Low — each with a standardized interpretation
- Creates **Summary of Findings (SoF) tables** with all required elements:
  - For dichotomous outcomes: relative effect (RR/OR/HR with CI), anticipated absolute effects (baseline risk and risk difference per 1000), number of participants, number of studies, GRADE rating with footnotes
  - For continuous outcomes: mean difference or SMD with CI, plain-language interpretation
- Ensures **PRISMA 2020 checklist compliance** across all 27 items:
  - Title, structured abstract, rationale, PICO question, eligibility criteria, information sources, search strategy, selection process, data items, RoB tool, effect measures, synthesis methods, reporting bias, certainty assessment, PRISMA flow diagram, study characteristics table, RoB figures, forest plots, funnel plots, SoF table, limitations, implications
- Provides a **manuscript structure template** with recommended section ordering for Methods, Results, and Supplementary materials
- Flags common reporting errors: vote-counting, overreliance on p-values, confusing certainty with effect size, missing PRISMA diagram, missing GRADE, search strategy not provided, conclusions exceeding the evidence

**Deliverables:** GRADE evidence profiles, Summary of Findings tables, PRISMA 2020 checklist, manuscript sections, supplementary materials checklist.

---

## Included Assets

| File/Folder | Description |
|---|---|
| `SKILL.md` | Main skill file — workflow orchestrator and decision logic |
| `references/01_question_protocol.md` | Phase 1: PICO frameworks, eligibility criteria, PRISMA-P protocol, registration |
| `references/02_search_strategy.md` | Phase 2: Database selection, search syntax, grey literature, filters |
| `references/03_screening.md` | Phase 3: Deduplication, screening process, PRISMA diagram, Cohen's kappa |
| `references/04_data_extraction.md` | Phase 4: Extraction form design, data conversions, pilot testing |
| `references/05_quality_assessment.md` | Phase 5: RoB 2, ROBINS-I, NOS, QUADAS-2, robvis visualization |
| `references/06_data_synthesis.md` | Phase 6: Effect measures, models, forest/funnel plots, heterogeneity, publication bias |
| `references/07_grade_reporting.md` | Phase 7: GRADE domains, SoF tables, PRISMA 2020 checklist, manuscript structure |
| `scripts/meta_analysis_template.R` | Ready-to-use R script for binary and continuous meta-analyses |
| `templates/PRISMA_2020_flow_diagram_*.docx` | Four official PRISMA 2020 flow diagram templates |

---

## R Packages Used

| Package | Purpose |
|---|---|
| `meta` | Core meta-analysis: `metabin()`, `metacont()`, `metaprop()`, `forest()`, `funnel()` |
| `metafor` | Advanced meta-analysis: `rma()`, `rma.mv()`, publication bias tests, trim-and-fill |
| `robvis` | Risk of bias visualization: `rob_summary()`, `rob_traffic_light()` |
| `mada` | Diagnostic accuracy meta-analysis: `reitsma()`, SROC curves |
| `esc` | Effect size conversion from various reported formats |
| `estmeansd` | Median/IQR to mean/SD conversion (Wan et al. method) |
| `dmetar` | Companion to the `meta` package for additional diagnostic functions |
| `irr` | Inter-rater reliability: Cohen's kappa |

---

## Standards & Guidelines

This skill is built upon and enforces compliance with:

- **PRISMA 2020** — Preferred Reporting Items for Systematic Reviews and Meta-Analyses (Page et al., 2021)
- **PRISMA-P** — PRISMA for Protocols (Shamseer et al., 2015)
- **Cochrane Handbook for Systematic Reviews of Interventions** (Higgins et al., 2023)
- **GRADE** — Grading of Recommendations, Assessment, Development and Evaluation (Guyatt et al., 2008)
- **RoB 2** — Revised Cochrane Risk of Bias tool for RCTs (Sterne et al., 2019)
- **ROBINS-I** — Risk of Bias in Non-randomized Studies of Interventions (Sterne et al., 2016)
- **QUADAS-2** — Quality Assessment of Diagnostic Accuracy Studies (Whiting et al., 2011)
- **Newcastle-Ottawa Scale** — for cohort and case-control studies (Wells et al.)
- **SWiM** — Synthesis Without Meta-analysis (Campbell et al., 2020)

---

## Example Prompts

```
"I want to do a systematic review on deep brain stimulation for Parkinson's disease"
"Help me build a PubMed search strategy for SSRIs in adolescent depression"
"I have 2,500 records after deduplication — help me set up screening"
"Create a data extraction form for my RCT review"
"I need to assess risk of bias using RoB 2 for these 12 RCTs"
"Run a meta-analysis with these continuous outcome data"
"Generate a forest plot and funnel plot for my results"
"Help me create a GRADE Summary of Findings table"
"Write the methods section for my systematic review manuscript"
```

---

## Dependencies

- **R** (>= 4.0) with packages: `meta`, `metafor`, `robvis`, `mada`, `esc`, `dmetar`, `estmeansd`, `irr`
- **Claude Code** with skill support enabled

---

---

# Revisao Sistematica & Meta-Analise — Claude Code Skill

**Uma skill customizada para o Claude Code que guia pesquisadores por todo o fluxo de trabalho para conduzir revisoes sistematicas e meta-analises em pesquisa medica e em saude.**

Segue as diretrizes do **PRISMA 2020**, do **Cochrane Handbook for Systematic Reviews of Interventions** e do framework **GRADE**.

---

## Indice

- [O Que e uma Skill do Claude Code?](#o-que-e-uma-skill-do-claude-code)
- [O Que Esta Skill Faz](#o-que-esta-skill-faz)
- [Instalacao](#instalacao)
- [As 7 Fases](#as-7-fases)
  - [Fase 1 — Pergunta de Pesquisa e Protocolo](#fase-1--pergunta-de-pesquisa-e-protocolo)
  - [Fase 2 — Estrategia de Busca](#fase-2--estrategia-de-busca)
  - [Fase 3 — Triagem e Selecao de Estudos](#fase-3--triagem-e-selecao-de-estudos)
  - [Fase 4 — Extracao de Dados](#fase-4--extracao-de-dados)
  - [Fase 5 — Avaliacao da Qualidade / Risco de Vies](#fase-5--avaliacao-da-qualidade--risco-de-vies)
  - [Fase 6 — Sintese de Dados e Meta-Analise](#fase-6--sintese-de-dados-e-meta-analise)
  - [Fase 7 — Avaliacao GRADE e Relatorio](#fase-7--avaliacao-grade-e-relatorio)
- [Arquivos Incluidos](#arquivos-incluidos)
- [Pacotes R Utilizados](#pacotes-r-utilizados)
- [Padroes e Diretrizes](#padroes-e-diretrizes)
- [Exemplos de Prompts](#exemplos-de-prompts)
- [Dependencias](#dependencias)

---

## O Que e uma Skill do Claude Code?

Uma **skill do Claude Code** e um arquivo Markdown (`.md`) colocado em um repositorio que instrui o Claude Code sobre como realizar uma tarefa especializada. Quando o Claude detecta que a solicitacao do usuario corresponde as palavras-chave da skill, ele carrega o arquivo e segue a orientacao estruturada. Esta skill e acionada por palavras-chave como *"revisao sistematica"*, *"meta-analise"*, *"PRISMA"*, *"PROSPERO"*, *"forest plot"*, *"risco de vies"*, *"questao PICO"*, *"GRADE"*, *"heterogeneidade"*, *"sintese de evidencias"*, entre outras.

---

## O Que Esta Skill Faz

Esta skill cobre o **pipeline completo** de uma revisao sistematica — desde a formulacao da pergunta de pesquisa ate a redacao do manuscrito final. Opera em tres camadas:

1. **`SKILL.md`** — O orquestrador principal: identifica em qual fase o usuario esta, fornece logica de decisao e delega para os arquivos de referencia especificos de cada fase.
2. **`references/`** — Sete guias de referencia detalhados, um por fase, carregados sob demanda.
3. **`templates/` e `scripts/`** — Ativos reutilizaveis incluindo templates do fluxograma PRISMA 2020 (`.docx`) e um script R modelo para meta-analise.

A skill nao fornece apenas conselhos genericos — ela produz **entregaveis concretos**: tabelas PICO, strings de busca especificas por base de dados, fluxogramas PRISMA, planilhas de extracao de dados, figuras de risco de vies, forest plots, funnel plots, tabelas GRADE de Sumario de Achados e secoes de manuscrito prontas para submissao a periodicos.

---

## Instalacao

1. Clone este repositorio para o seu projeto ou diretorio de trabalho.
2. O Claude Code detectara automaticamente o `SKILL.md` e o carregara quando palavras-chave relevantes aparecerem nos seus prompts.

Nenhuma configuracao adicional e necessaria.

---

## As 7 Fases

### Fase 1 — Pergunta de Pesquisa e Protocolo

**Contexto academico:** Toda revisao sistematica comeca com uma pergunta de pesquisa bem definida e respondivel. A pergunta determina o tipo de revisao, a estrategia de busca, os criterios de elegibilidade e todas as decisoes subsequentes. Uma pergunta mal especificada e nao registrada e a fonte mais comum de vies em revisoes sistematicas.

**O que a skill faz:**

- Ajuda a selecionar o framework apropriado com base no tipo de revisao:
  - **PICO / PICOTS** — revisoes de terapia e intervencao (Populacao, Intervencao, Comparador, Desfecho, Tempo, Tipo de estudo, Cenario)
  - **SPIDER** — revisoes qualitativas (Amostra, Fenomeno de Interesse, Desenho, Avaliacao, Tipo de pesquisa)
  - **CoCoPop** — revisoes de prevalencia e incidencia (Condicao, Contexto, Populacao)
  - **PIRD** — revisoes de acuracia diagnostica (Populacao, Teste indice, Padrao de referencia, Diagnostico)
  - **PECO** — revisoes de etiologia e fatores de risco (Populacao, Exposicao, Comparador, Desfecho)
  - **PIF** — revisoes prognosticas (Populacao, Fator prognostico indice, Seguimento/desfechos)
- Gera uma tabela PICOTS estruturada com definicoes e exemplos
- Constroi criterios de inclusao e exclusao nao redundantes
- Redige o protocolo completo seguindo o **PRISMA-P** (Preferred Reporting Items for Systematic Review and Meta-Analysis Protocols)
- Orienta o registro do protocolo no **PROSPERO**, OSF Registries, Research Registry ou INPLASY

**Entregaveis:** Tabela PICOTS, lista de criterios de elegibilidade, documento de protocolo conforme PRISMA-P, orientacao para registro.

---

### Fase 2 — Estrategia de Busca

**Contexto academico:** A estrategia de busca e a espinha dorsal de uma revisao sistematica. Uma busca inadequada leva a vies de selecao e compromete toda a revisao. O Cochrane Handbook recomenda pesquisar no minimo tres bases de dados e usar tanto vocabulario controlado (MeSH, Emtree, DeCS) quanto termos livres para maximizar a sensibilidade.

**O que a skill faz:**

- Recomenda bases de dados com base no topico da revisao (MEDLINE/PubMed, Embase, CENTRAL como principais; PsycINFO, CINAHL, LILACS, Web of Science, Scopus, CNKI como suplementares)
- Constroi **strings de busca especificas por base de dados** com a sintaxe correta para cada plataforma:
  - PubMed: `[MeSH]`, `[tiab]`, truncamento com `*`
  - Ovid MEDLINE: `exp`, `.ti,ab.`, formato numerado linha por linha
  - Embase (Ovid): termos Emtree em vez de MeSH
  - Cochrane CENTRAL: `MeSH descriptor:`, `:ti,ab,kw`
  - LILACS/BVS: `mh:`, `tw:`, descritores DeCS, truncamento com `$`
- Integra filtros metodologicos validados (Cochrane Highly Sensitive Search Strategy para ECRs, filtros de acuracia diagnostica)
- Identifica fontes de literatura cinzenta: ClinicalTrials.gov, WHO ICTRP, OpenGrey, ProQuest Dissertations, anais de congressos
- Planeja metodos de busca suplementar: busca por citacao, busca de citacao direta, contato com especialistas, busca manual
- Documenta a busca completa para reprodutibilidade e apendice do manuscrito

**Entregaveis:** Strings de busca especificas por base de dados, plano de busca na literatura cinzenta, tabela de documentacao da busca.

---

### Fase 3 — Triagem e Selecao de Estudos

**Contexto academico:** A triagem deve seguir um processo transparente e reprodutivel para minimizar o vies de selecao. O PRISMA 2020 exige um fluxograma documentando cada etapa de identificacao, triagem, elegibilidade e inclusao. Dois revisores independentes sao necessarios em cada etapa.

**O que a skill faz:**

- Orienta a estrategia de deduplicacao usando gerenciadores de referencias (Endnote, Zotero, Mendeley, Covidence)
- Estrutura o processo de triagem em duas etapas:
  - **Triagem de titulo e resumo** com calibracao piloto (50-100 registros)
  - **Triagem de texto completo** com categorias padronizadas de razao de exclusao (populacao errada, intervencao errada, comparador errado, desfecho errado, desenho de estudo errado, publicacao duplicada, dados insuficientes, texto completo indisponivel)
- Compara ferramentas de triagem: Covidence, Rayyan, ASReview, Abstrackr, DistillerSR
- Gera **fluxogramas PRISMA 2020** — quatro templates oficiais incluidos para revisoes novas/atualizadas com apenas bases de dados ou bases de dados mais outros metodos
- Calcula o **kappa de Cohen (k)** para confiabilidade inter-avaliadores nas duas etapas de triagem, com diretrizes de interpretacao (de concordancia leve ate quase perfeita)

**Entregaveis:** Fluxograma PRISMA 2020 (template `.docx` ou programatico), estatisticas de confiabilidade inter-avaliadores, documentacao das razoes de exclusao.

---

### Fase 4 — Extracao de Dados

**Contexto academico:** A extracao de dados converte informacoes brutas dos estudos em um conjunto de dados estruturado e analisavel. Erros nesta etapa se propagam diretamente para a meta-analise. A extracao deve ser realizada em duplicata, testada em piloto e padronizada.

**O que a skill faz:**

- Projeta uma planilha de extracao com multiplas abas (`.xlsx`) com campos padronizados:
  - **Caracteristicas do estudo:** ID do estudo, pais, desenho, cenario, financiamento, conflitos de interesse, registro, tamanho amostral
  - **Caracteristicas da populacao:** N por grupo, idade, sexo, gravidade da doenca, comorbidades, perdas de seguimento
  - **Detalhes da intervencao:** tipo, dose, frequencia, duracao, co-intervencoes, adesao
  - **Dados de desfecho:** instrumento, direcao da escala, amplitude, momento da avaliacao, n/media/DP ou eventos/total por grupo, estimativas de efeito com ICs
- Lida com **conversoes de dados** para meta-analise:
  - Mediana + IIQ/amplitude para media + DP usando o **metodo de Wan et al. (2014)** via pacote R `estmeansd`
  - EP para DP: `DP = EP x raiz(n)`
  - IC 95% para DP: `DP = raiz(n) x (limite superior - limite inferior) / 3,92`
  - Porcentagens para eventos: `eventos = % x n / 100`
  - Curvas de Kaplan-Meier para HR usando o **metodo de Tierney et al. (2007)**
  - Calculo reverso de tamanhos de efeito a partir de valores-p usando o pacote R `esc`
- Orienta o teste piloto em 3-5 estudos representativos
- Identifica armadilhas comuns: confundir DP com EP, misturar direcoes de escala, contagem dupla de multiplas publicacoes, ITT vs. por-protocolo, extrair conclusoes em vez de dados brutos

**Entregaveis:** Planilha de extracao de dados padronizada, documentacao de conversoes de dados.

---

### Fase 5 — Avaliacao da Qualidade / Risco de Vies

**Contexto academico:** A validade interna dos estudos incluidos afeta diretamente a certeza das conclusoes da revisao. A avaliacao do risco de vies (RoB) e realizada no nivel dos dominios — escores compostos de qualidade sao explicitamente desencorajados pela Cochrane. A escolha da ferramenta de avaliacao depende do desenho do estudo.

**O que a skill faz:**

- Seleciona a ferramenta de RoB apropriada por meio de uma arvore de decisao:
  - **RoB 2** (Cochrane) para ECRs — 5 dominios: processo de randomizacao, desvios das intervencoes, dados de desfecho faltantes, mensuracao do desfecho, selecao do resultado relatado
  - **ROBINS-I** para estudos nao randomizados de intervencoes — 7 dominios incluindo confundimento, selecao, classificacao, desvios, dados faltantes, mensuracao, resultado relatado
  - **ROBINS-E** ou **Newcastle-Ottawa Scale (NOS)** para estudos nao randomizados de exposicoes — NOS pontua de 0-9 estrelas em selecao, comparabilidade e desfecho/exposicao
  - **QUADAS-2** para estudos de acuracia diagnostica — 4 dominios: selecao de pacientes, teste indice, padrao de referencia, fluxo e temporalidade
  - **QUIPS** para estudos prognosticos
  - **AMSTAR 2** ou **ROBIS** para revisoes guarda-chuva de revisoes sistematicas
  - **JBI Critical Appraisal Checklist** para estudos de prevalencia
- Gera julgamentos no nivel dos dominios com justificativa de suporte
- Cria visualizacoes com qualidade de publicacao usando o pacote R **`robvis`**:
  - **Traffic light plots** — avaliacao codificada por cores por estudo e por dominio
  - **Graficos de barras resumo** — proporcao de estudos em cada nivel de risco por dominio
- Enfatiza que o RoB deve ser avaliado por desfecho (nao por estudo), por dois revisores independentes

**Entregaveis:** Tabela resumo de RoB, figura traffic light, grafico de barras resumo, justificativas no nivel dos dominios.

---

### Fase 6 — Sintese de Dados e Meta-Analise

**Contexto academico:** Meta-analise e a combinacao estatistica de resultados de dois ou mais estudos para produzir uma estimativa ponderada combinada. Ela aumenta o poder estatistico, melhora a precisao e permite explorar a heterogeneidade. No entanto, o agrupamento so e apropriado quando os estudos sao suficientemente semelhantes em seus elementos PICO — caso contrario, a sintese narrativa seguindo as diretrizes **SWiM (Synthesis Without Meta-analysis)** e necessaria.

**O que a skill faz:**

- Fornece uma **arvore de decisao** sobre se os dados devem ser agrupados ou se deve ser usada a sintese narrativa
- Seleciona a **medida de efeito** apropriada:
  - *Desfechos dicotomicos:* Risco Relativo (RR), Odds Ratio (OR), Diferenca de Risco (RD)
  - *Desfechos continuos:* Diferenca de Medias (DM) para estudos com a mesma escala, Diferenca Padronizada de Medias (DPM / g de Hedges) para escalas diferentes
  - *Tempo ate o evento:* Hazard Ratio (HR)
  - *Acuracia diagnostica:* Sensibilidade, Especificidade, DOR, curva SROC, Razoes de Verossimilhanca
  - *Proporcoes:* transformacao logit ou Freeman-Tukey para prevalencia/incidencia
- Seleciona o **modelo estatistico** com justificativa:
  - **Modelo de efeito fixo** — assume um unico efeito verdadeiro; pondera pela variancia inversa; apropriado quando os estudos sao muito homogeneos
  - **Modelo de efeitos aleatorios** — assume uma distribuicao de efeitos verdadeiros; contabiliza a variancia entre estudos (tau-quadrado); recomendado como padrao para a maioria das meta-analises clinicas
  - **Ajuste de Hartung-Knapp** para intervalos de confianca mais precisos em modelos de efeitos aleatorios
  - **Estimadores de tau-quadrado:** DerSimonian-Laird (DL), Maxima Verossimilhanca Restrita (REML)
- Gera **codigo R** para todos os tipos de meta-analise usando os pacotes `meta` e `metafor`:
  - `metabin()` para desfechos binarios
  - `metacont()` para desfechos continuos
  - `metaprop()` para proporcoes
  - `rma()` para variancia inversa generica (efeitos pre-calculados, incluindo HR)
- Cria **forest plots com qualidade de publicacao** com rotulos customizaveis, intervalos de predicao e estatisticas de heterogeneidade
- Avalia a **heterogeneidade** de forma abrangente:
  - **Teste Q de Cochran** — testa a hipotese nula de homogeneidade (limiar p < 0,10 devido ao baixo poder)
  - **I-quadrado (I2)** — proporcao da variabilidade devida a heterogeneidade e nao ao acaso (0-40% baixa, 30-60% moderada, 50-90% substancial, 75-100% consideravel)
  - **Tau-quadrado (tau2)** — variancia absoluta entre estudos no modelo de efeitos aleatorios
  - **Intervalo de predicao** — faixa na qual o efeito verdadeiro de um estudo futuro cairia 95% das vezes; mais informativo clinicamente do que o I-quadrado isolado
- Realiza **analises de subgrupo** (pre-especificadas no protocolo) por desenho do estudo, risco de vies, dose da intervencao, gravidade da doenca, regiao geografica ou duracao do seguimento
- Realiza **analises de sensibilidade:**
  - Analise leave-one-out com `metainf()`
  - Exclusao de estudos com alto risco de vies
  - Comparacao modelo de efeito fixo vs. efeitos aleatorios
  - Exclusao de outliers
  - Comparacao de medidas de efeito (OR vs. RR)
  - Exclusao de estudos com dados imputados
- Avalia o **vies de publicacao** (quando >= 10 estudos):
  - **Funnel plots** — avaliacao visual de efeitos de pequenos estudos
  - **Teste de regressao de Egger** — para desfechos continuos
  - **Teste de Peters** — preferido ao de Egger para desfechos binarios com OR
  - **Metodo trim-and-fill** — estima e imputa estudos faltantes para produzir uma estimativa combinada ajustada
- Para revisoes onde a meta-analise nao e apropriada, segue as **diretrizes SWiM**: agrupamento de estudos, relato da direcao e magnitude dos efeitos, tabelas estruturadas, discussao qualitativa da heterogeneidade — e proibe explicitamente a contagem de votos por significancia estatistica

**Entregaveis:** Forest plots, funnel plots, estatisticas de heterogeneidade, resultados de analises de subgrupo e sensibilidade, avaliacao de vies de publicacao, scripts R, tabelas de sintese narrativa.

---

### Fase 7 — Avaliacao GRADE e Relatorio

**Contexto academico:** O **framework GRADE** (Grading of Recommendations, Assessment, Development and Evaluation) classifica a certeza da evidencia **por desfecho** em cinco dominios. E o padrao internacional utilizado pela Cochrane, OMS e pela maioria dos grandes periodicos. A certeza GRADE reflete a confianca na estimativa, nao a magnitude ou direcao do efeito. Uma revisao pode ter alta certeza de que uma intervencao nao tem efeito.

**O que a skill faz:**

- Aplica o **framework GRADE**:
  - Certeza inicial: Alta para ECRs, Baixa para estudos observacionais
  - **Cinco dominios que reduzem a certeza:** risco de vies, inconsistencia (alto I2, intervalo de predicao cruzando o nulo), falta de direcionalidade (incompatibilidade de populacao/intervencao/desfecho), imprecisao (ICs amplos, tamanho otimo de informacao nao atingido), vies de publicacao
  - **Tres dominios que aumentam a certeza** (apenas estudos observacionais): efeito grande (RR >2 ou <0,5), gradiente dose-resposta, confundimento residual favorecendo o nulo
  - Cada dominio pode ser rebaixado em -1 (serio) ou -2 (muito serio)
  - **Niveis finais:** Alta, Moderada, Baixa, Muito Baixa — cada um com uma interpretacao padronizada
- Cria **tabelas de Sumario de Achados (SoF)** com todos os elementos exigidos:
  - Para desfechos dicotomicos: efeito relativo (RR/OR/HR com IC), efeitos absolutos antecipados (risco basal e diferenca de risco por 1.000), numero de participantes, numero de estudos, classificacao GRADE com notas de rodape
  - Para desfechos continuos: diferenca de medias ou DPM com IC, interpretacao em linguagem simples
- Garante a **conformidade com o checklist PRISMA 2020** em todos os 27 itens:
  - Titulo, resumo estruturado, justificativa, pergunta PICO, criterios de elegibilidade, fontes de informacao, estrategia de busca, processo de selecao, itens de dados, ferramenta de RoB, medidas de efeito, metodos de sintese, vies de relato, avaliacao de certeza, fluxograma PRISMA, tabela de caracteristicas dos estudos, figuras de RoB, forest plots, funnel plots, tabela SoF, limitacoes, implicacoes
- Fornece um **template de estrutura do manuscrito** com a ordem recomendada de secoes para Metodos, Resultados e Materiais suplementares
- Sinaliza erros comuns de relato: contagem de votos, dependencia excessiva de valores-p, confundir certeza com tamanho de efeito, ausencia do fluxograma PRISMA, ausencia do GRADE, estrategia de busca nao fornecida, conclusoes que excedem a evidencia

**Entregaveis:** Perfis de evidencia GRADE, tabelas de Sumario de Achados, checklist PRISMA 2020, secoes do manuscrito, checklist de materiais suplementares.

---

## Arquivos Incluidos

| Arquivo/Pasta | Descricao |
|---|---|
| `SKILL.md` | Arquivo principal da skill — orquestrador do fluxo de trabalho e logica de decisao |
| `references/01_question_protocol.md` | Fase 1: Frameworks PICO, criterios de elegibilidade, protocolo PRISMA-P, registro |
| `references/02_search_strategy.md` | Fase 2: Selecao de bases de dados, sintaxe de busca, literatura cinzenta, filtros |
| `references/03_screening.md` | Fase 3: Deduplicacao, processo de triagem, fluxograma PRISMA, kappa de Cohen |
| `references/04_data_extraction.md` | Fase 4: Desenho do formulario de extracao, conversoes de dados, teste piloto |
| `references/05_quality_assessment.md` | Fase 5: RoB 2, ROBINS-I, NOS, QUADAS-2, visualizacao com robvis |
| `references/06_data_synthesis.md` | Fase 6: Medidas de efeito, modelos, forest/funnel plots, heterogeneidade, vies de publicacao |
| `references/07_grade_reporting.md` | Fase 7: Dominios GRADE, tabelas SoF, checklist PRISMA 2020, estrutura do manuscrito |
| `scripts/meta_analysis_template.R` | Script R pronto para uso para meta-analises binarias e continuas |
| `templates/PRISMA_2020_flow_diagram_*.docx` | Quatro templates oficiais de fluxogramas PRISMA 2020 |

---

## Pacotes R Utilizados

| Pacote | Finalidade |
|---|---|
| `meta` | Meta-analise principal: `metabin()`, `metacont()`, `metaprop()`, `forest()`, `funnel()` |
| `metafor` | Meta-analise avancada: `rma()`, `rma.mv()`, testes de vies de publicacao, trim-and-fill |
| `robvis` | Visualizacao de risco de vies: `rob_summary()`, `rob_traffic_light()` |
| `mada` | Meta-analise de acuracia diagnostica: `reitsma()`, curvas SROC |
| `esc` | Conversao de tamanho de efeito a partir de diversos formatos relatados |
| `estmeansd` | Conversao de mediana/IIQ para media/DP (metodo de Wan et al.) |
| `dmetar` | Complemento ao pacote `meta` para funcoes diagnosticas adicionais |
| `irr` | Confiabilidade inter-avaliadores: kappa de Cohen |

---

## Padroes e Diretrizes

Esta skill e construida sobre e garante conformidade com:

- **PRISMA 2020** — Preferred Reporting Items for Systematic Reviews and Meta-Analyses (Page et al., 2021)
- **PRISMA-P** — PRISMA for Protocols (Shamseer et al., 2015)
- **Cochrane Handbook for Systematic Reviews of Interventions** (Higgins et al., 2023)
- **GRADE** — Grading of Recommendations, Assessment, Development and Evaluation (Guyatt et al., 2008)
- **RoB 2** — Ferramenta revisada da Cochrane para risco de vies em ECRs (Sterne et al., 2019)
- **ROBINS-I** — Risk of Bias in Non-randomized Studies of Interventions (Sterne et al., 2016)
- **QUADAS-2** — Quality Assessment of Diagnostic Accuracy Studies (Whiting et al., 2011)
- **Newcastle-Ottawa Scale** — para estudos de coorte e caso-controle (Wells et al.)
- **SWiM** — Synthesis Without Meta-analysis (Campbell et al., 2020)

---

## Exemplos de Prompts

```
"Quero fazer uma revisao sistematica sobre estimulacao cerebral profunda para doenca de Parkinson"
"Me ajude a construir uma estrategia de busca no PubMed para ISRS na depressao adolescente"
"Tenho 2.500 registros apos deduplicacao — me ajude a configurar a triagem"
"Crie um formulario de extracao de dados para minha revisao de ECRs"
"Preciso avaliar o risco de vies usando RoB 2 para estes 12 ECRs"
"Rode uma meta-analise com estes dados de desfechos continuos"
"Gere um forest plot e um funnel plot para meus resultados"
"Me ajude a criar uma tabela GRADE de Sumario de Achados"
"Escreva a secao de metodos para o manuscrito da minha revisao sistematica"
```

---

## Dependencias

- **R** (>= 4.0) com os pacotes: `meta`, `metafor`, `robvis`, `mada`, `esc`, `dmetar`, `estmeansd`, `irr`
- **Claude Code** com suporte a skills habilitado
