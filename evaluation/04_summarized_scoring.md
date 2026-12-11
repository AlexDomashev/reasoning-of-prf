# Reasoning of PRF — Consolidated Evaluation Results

Independent scoring was performed on unmodified test outputs across 30 formal runs (10 questions × 3 tracks) against [`00_evaluation_reference.yaml`](00_evaluation_reference.yaml) by two separate evaluators (**Anthropic Claude Sonnet 5.5** and **OpenAI GPT-6**). Original scorecards are preserved unchanged and combined as an equal-weight average.

*Note: `00_evaluation_reference.yaml` was finalized after formal execution and frozen before independent scoring.*

## Consolidated Scorecard

| Track | Available Knowledge | Delivered — Claude | Delivered — GPT | Delivered — Mean | Quality Mean (0–5) |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **PRF (MCP)** | `48.0 / 49` (98.0%) | `43.0` (87.8%) | `48.0` (98.0%) | **`45.5` (92.9%)** | **`4.69`** (93.8%) |
| **PPR (MCP)** | `48.5 / 49` (99.0%) | `41.5` (84.7%) | `35.5` (72.4%)\* | **`38.5` (78.6%)\*** | **`4.17`** (83.4%)\* |
| **PDF (Resume)** | `34.5 / 49` (70.4%) | `33.5` (68.4%) | `34.5` (70.4%) | **`34.0` (69.4%)** | **`4.54`** (90.8%) |

## Comparative Summary: PPR Graph vs. PDF Resume

| Measurement | PPR (MCP) | PDF (Resume) | Difference |
| :--- | :---: | :---: | :---: |
| **Knowledge availability** | 99.0% | 70.4% | **+28.6 pp** |
| **Delivered coverage** | 78.6%\* | 69.4% | **+9.2 pp** |
| **Response quality** | 83.4%\* | 90.8% | **−7.4 pp** |

## Architectural Insight: Three Distinct Layers

Evaluating PPR separates performance into three distinct layers, each with its own engineering responsibility and limits:

1. **Knowledge Product (`99.0%`):** Share of expected career knowledge preserved in `ppr.rl`—14 equivalent knowledge elements beyond the PDF resume, including career decisions, rejected alternatives, personal principles, education-to-project links, and per-project skill mappings.
2. **Knowledge Retrieval (`79.4%` — Unguided Baseline):** Share of available PPR knowledge successfully surfaced in answers (`38.5 / 48.5`), compared to `98.6%` on the PDF. Crucially, the test **intentionally omitted all query syntax hints and schema instructions** (such as Cypher array filtering with `ANY(... IN list)` or traversal hints) to measure pure, unassisted AI retrieval. While a flat PDF sits in context all at once, unguided live MCP querying is a plausible contributor to occasional omissions (such as an independent engagement in `PPR_01` and per-project skill labels in `PPR_06`). The observed `79.4%` represents an unguided retrieval baseline; lightweight schema and query guidance may improve retrieval coverage, although this improvement was not measured within the current project scope.
3. **Independent AI Evaluation (`83.4%`):** Average response quality assigned by evaluators, reflecting both retrieval misses and scoring variance between models.

Improving the knowledge model, AI retrieval, and AI evaluation are distinct engineering responsibilities—reinforcing the separation of knowledge design from application design.

## Key Observations

* **PRF Self-Demonstrating Validation:** Querying `prf.rl` achieved **92.9%** delivered coverage and **`4.69 / 5.0`** (`93.8%`) quality, consistently distinguishing verified facts from assumptions, anecdotal signals, hypotheses, and unmeasured outcomes.
* **\*Observed Evaluator Disagreements & Scoring Inconsistencies (Unmodified):** On `PPR (MCP)`, two material scoring discrepancies affected the consolidated PPR results: (1) a confirmed internal scoring slip in GPT-6 on `PPR_04_E03` (written note confirmed correct classification, but the score was recorded as `0`), and (2) cross-evaluator disagreements on `PPR_07` and `PPR_08`, where Claude scored recorded career decisions and personal principles as delivered while GPT scored them as absent. Both scorecards are kept unmodified for auditability and illustrate why cross-model evaluation is necessary.

---

*Supporting artifacts: [`00_evaluation_methodology.md`](00_evaluation_methodology.md) | [`00_evaluation_reference.yaml`](00_evaluation_reference.yaml) | [`03_claude_scoring.yaml`](03_claude_scoring.yaml) | [`03_gpt_scoring.yaml`](03_gpt_scoring.yaml) | [`README.md`](README.md)*