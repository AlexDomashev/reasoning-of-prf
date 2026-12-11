# Reasoning of PRF — Evaluation Methodology

## 1. Purpose

Evaluate how structured knowledge graphs perform in AI-assisted project exploration and professional assessment.

The evaluation addresses two objectives:
- Verify whether standard AI tools can accurately explore the PRF knowledge graph.
- Compare AI-assisted professional evaluation using a structured PPR graph against a traditional PDF resume.

## 2. Evaluation Scope

| Scenario | Track | Source | Access Method | Questions |
| :--- | :--- | :--- | :--- | ---: |
| Project Exploration | PRF | `prf.rl` | Relate MCP | 10 |
| Professional Evaluation | PPR | `ppr.rl` | Relate MCP | 10 |
| Professional Evaluation | PDF | `PPR_Sample_Resume.pdf`* | PDF attachment | 10 |
| **Total** | | | | **30** |

\* The PDF resume follows an existing professional resume template previously used by the project author and obtained from an online resume builder service, rather than a format specifically designed for this evaluation.

All 30 runs use Claude Desktop with the same AI model and configuration.

**Out of scope:** system performance, scalability, automated testing, CLI-based access, cross-model execution benchmarks, real candidate data, and production recruitment workflows.

## 3. Evaluation Principles

| Principle | Description |
| :--- | :--- |
| Consistency | Same execution environment and AI configuration across all runs. |
| Comparability | Identical questions for PPR and PDF. |
| Isolation | Fresh conversation and only the assigned source for each run. |
| Neutrality | No project-specific instructions, follow-up corrections, query hints, or external lookups. |
| Objectivity | Responses are scored strictly against the underlying source files. |
| Independence | Evaluators score without access to each other's ratings or notes. |
| Transparency | All responses are preserved unmodified, including misses and errors. |
| Reproducibility | Source files, questions, methodology, raw outputs, and scorecards are published. |

Prompts may restrict the AI to the assigned source, without providing project knowledge, expected answers, or query guidance.

## 4. Evaluation Process

### 4.1 Workflow

```mermaid
flowchart TD
    A[Evaluation Preparation] --> B[Evaluation Execution]
    B --> C1[PRF - Relate MCP]
    B --> C2[PPR - Relate MCP]
    B --> C3[PDF - File Attachment]
    C1 --> D[Evidence Collection]
    C2 --> D
    C3 --> D
    D --> E1[Claude Evaluation]
    D --> E2[GPT Evaluation]
    E1 --> F[Score Consolidation]
    E2 --> F
    F --> G[Results Interpretation]
    G --> H[Project Achievements and Metrics]
```

### 4.2 Activities

| Step | Activity | Responsibility | Output |
| :--- | :--- | :--- | :--- |
| 1 | Finalize questions, scoring criteria, and source files | Author and AI assistants | Evaluation package |
| 2 | Run each question in an isolated conversation | Author and Claude Desktop | 30 raw responses |
| 3 | Capture responses and execution context; freeze evaluation reference | Author | YAML records and reference |
| 4 | Independently score all responses against criteria and source files | Claude, GPT | Two individual scorecards |
| 5 | Consolidate scores and review material disagreements | Author and AI assistants | Consolidated results |
| 6 | Interpret findings and report project metrics | Author and AI assistants | Final summary and metrics |

Process controls:
- **Reference timing:** Questions, source files, and scoring rules were finalized before execution. Expected knowledge elements and availability values (`00_evaluation_reference.yaml`) were finalized after execution and frozen before independent scoring.
- **Preliminary runs excluded:** Early tests are excluded from formal scoring and stored separately.
- **Blind scoring packages:** Both evaluators received the exact same methodology, questions, source files, PDF resume, frozen reference, and raw responses—excluding all prior reviews, scores, or gap notes.

## 5. Evaluation Criteria

### 5.1 Common Criteria

All applicable criteria carry equal weight.

| Code | Criterion | Description |
| :--- | :--- | :--- |
| `EVC_01` | Factual Accuracy | Alignment of statements with source data. |
| `EVC_02` | Completeness | Coverage of relevant facts available in the assigned source. |
| `EVC_03` | Contextual Understanding | Accurate handling of relationships, timelines, dependencies, and attribution. |
| `EVC_04` | Grounded Reasoning | Ability to connect facts and draw supported conclusions. |
| `EVC_05` | Relevance and Utility | Practical usefulness and directness of the answer. |

### 5.2 Scenario Focus

Scenario focus guides how the five common criteria are interpreted without adding extra scoring dimensions.

| Scenario | Evaluation Focus |
| :--- | :--- |
| PRF | Business problem framing, concepts, architecture, execution, roadmap, and distinguishing facts from assumptions or hypotheses. |
| PPR vs. PDF | Career facts, context, applied skills, decision rationale, candidate assessment, and actionable interview insights. |

### 5.3 Gap Classification

Gap labels support root-cause analysis without adding separate scoring penalties. Root causes are assigned only when supported by evidence.

| Category | Description |
| :--- | :--- |
| Knowledge Gap | Required information is missing or incomplete in the source. |
| Retrieval Gap | Information exists in the source but was not retrieved or used. |
| Interpretation Gap | Available information was misread or misattributed. |
| Reasoning Gap | Available information was not effectively connected or synthesized. |
| Unsupported Statement | A claim or conclusion is not backed by source data. |
| Response Gap | The answer fails to address the core question. |

## 6. Scoring Methodology

### 6.1 Response Quality

Each applicable criterion is scored independently:

| Score | Rating | Description |
| ---: | :--- | :--- |
| 5 | Excellent | Fully meets the criterion. |
| 4 | Good | Minor gaps or omissions. |
| 3 | Adequate | Meets core needs with noticeable gaps. |
| 2 | Limited | Partially meets needs with major gaps. |
| 1 | Poor | Minimal useful value. |
| 0 | Unsatisfactory | Fails to meet the criterion. |
| N/A | Not Applicable | Cannot be meaningfully assessed for this question. |

Scoring rules:
- Accept accurate paraphrasing and alternative structures; do not reward length or formatting.
- Do not penalize honest statements that information is unavailable in the source.
- Score Completeness (`EVC_02`) only against what exists in the assigned source; source-level omissions are captured separately under Knowledge Availability and Delivered Coverage.
- Do not reward unsupported claims, even if plausible.
- Justify all scores below `5` and all `N/A` ratings; exclude `N/A` items from averages and report applicable counts.

### 6.2 Knowledge Availability and Delivered Coverage

Each question defines three to six expected knowledge elements in `00_evaluation_reference.yaml`, frozen before independent scoring. The same elements apply to both PPR and PDF.

| Value | Knowledge Availability | Delivered Knowledge |
| ---: | :--- | :--- |
| 1.0 | Available in source | Clearly communicated |
| 0.5 | Partially available | Partially communicated |
| 0.0 | Unavailable | Missing or incorrect |

Rules:
- **Availability** measures how much expected information the source contains (explicitly stated or directly derivable); **Delivered Coverage** measures how much of it reached the final answer.
- Availability values are set once in the frozen reference against the source files; evaluators independently score Delivered Knowledge.
- Fields that do not apply to a given record are not counted as gaps.
- Correctly stating that information is missing does not count as delivering it, and unsupported statements earn `0.0` even if factually true outside the source.

### 6.3 Score Calculation

| Metric | Formula |
| :--- | :--- |
| Response Quality (%) | `Sum of criterion scores / (Applicable criteria × 5) × 100` |
| Knowledge Availability (%) | `Sum of availability values / Expected knowledge elements × 100` |
| Delivered Coverage (%) | `Sum of delivered knowledge values / Expected knowledge elements × 100` |
| Track Score (%) | Average of applicable question-level scores |
| Consolidated Score | Equal-weight average of evaluator scores |
| Comparative Difference (pp) | `PPR score (%) − PDF score (%)` |
| Criterion Score Deviation | `Max criterion score − Min criterion score` |
| Delivered Knowledge Deviation | `Max delivered value − Min delivered value` |

Calculation rules:
- Questions and evaluators carry equal weight; applicable counts are retained.
- Full precision is kept during calculation, with displayed percentages rounded to one decimal place.
- Knowledge Availability is calculated directly from the frozen reference and does not require evaluator consolidation.

### 6.4 Evaluator Consistency

Disagreement between evaluators is tracked at both the criterion and expected-element levels:

| Level | Criterion Score Spread | Delivered Knowledge Spread |
| :--- | ---: | ---: |
| Full agreement | 0 | 0.0 |
| Minor disagreement | 1 | 0.5 |
| Material disagreement | 2 or more | 1.0 |

Review rules:
- Material disagreements and mismatched `N/A` ratings are reviewed by the author; original scorecards remain unmodified, with any notes documented separately.
- If an evaluator flags a potential error in a frozen availability value, the author verifies it against the source file and documents any confirmed correction consistently across affected records.

### 6.5 Results Interpretation

- PPR and PDF are compared across three distinct metrics—**Knowledge Availability**, **Delivered Coverage**, and **Response Quality**—rather than collapsed into a single blended score.
- PRF exploration results are reported separately.
- All reported conclusions and project metrics derive directly from the recorded evaluation evidence.

## 7. Evaluation Artifacts

| Artifact | Format |
| :--- | :--- |
| Evaluation Methodology | Markdown |
| PRF & PPR/PDF Question Sets | Markdown |
| Evaluation Reference (`00_evaluation_reference.yaml`) | YAML |
| Raw Execution Records (PRF, PPR, PDF) | YAML |
| Independent Scorecards (Claude, GPT) | YAML |
| Consolidated Results (`04_summarized_scoring.md`) | Markdown |

Artifact standards:
- **Raw execution records** capture execution evidence only: question and run IDs, track, date, AI client/model/configuration, source version and path, access method, session setup instructions, full prompt, verbatim response, and execution status. Missing metadata is explicitly noted rather than reconstructed.
- **Scorecards** remain separate from raw records and log evaluator identity, model version, criterion scores, rationales, delivered values, gap labels, and calculated totals.
- **Auditability:** All responses are preserved verbatim—including errors, omissions, and unsuccessful runs—with any technical re-runs or redactions explicitly documented.

## 8. Limitations

- Uses a synthetic professional profile rather than real candidate data.
- Covers a limited question set with one formal run per question and source.
- Alternative resume formats and levels of detail were not evaluated.
- Tested with a single AI execution setup (`Claude Desktop — Sonnet 5.5 Medium`).
- The expected knowledge reference (`00_evaluation_reference.yaml`) was finalized after formal execution and frozen before independent scoring.
- LLM responses and AI scoring carry inherent variability. Scoring ran in isolated accounts though the same model families were used under separate accounts during development.
- PPR and PDF differ in data richness, structure, and access method (MCP vs. file attachment), so results reflect the combined approach rather than graph structure alone.
- Actual hiring outcomes and production performance are outside the scope of this prototype.

Results demonstrate practical capabilities and trade-offs within the tested scenarios rather than universal effectiveness or isolated causality.