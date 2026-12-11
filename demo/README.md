# Reasoning of PRF — Project Demonstration

## 1. Objective

Demonstrated how a standard AI tool explores project reasoning and an integrated professional knowledge profile using the same portable Relate knowledge product—without a dedicated application, data conversion, or switching knowledge sources.

**The model is the product.**

## 2. Demonstration Environment

| Component | Configuration |
| :--- | :--- |
| Knowledge product | [`prf.rl`](../relate/prf.rl) — combined PRF proposal and PPR sample |
| Graph database | Relate v1.5.0 |
| Direct access | Relate CLI via PowerShell, read-only |
| AI client | Claude Desktop |
| AI model | Sonnet 5.5 - Medium |
| AI integration | Native Relate MCP (`relate-prf`), read-only |

The environment was configured using Options 1 and 3 of the [Setup & Integration Instructions](../docs/setup_instructions.md). Claude Desktop started the configured MCP server automatically; no separate Bolt server was required.

## 3. Demonstration Scenario

### 3.1. Direct Knowledge Access

A read-only Cypher query was executed via Relate CLI from PowerShell using the absolute path to `prf.rl` (with `relate` on the system `PATH`):

```powershell
relate --database "C:\path\prf.rl" --read-only "MATCH (n) RETURN count(n)"
```

Observed result:

```json
{"count(n)":78}
```

Claude Desktop was then opened to a new, empty conversation, the running `relate-prf` MCP integration was verified under **Profile → Settings → Desktop app → Extensions → Manage**, and the session was started.

### 3.2. Session Initialization

The session was initialized with the following source-only instruction:

> Use only the knowledge available in the `relate-prf` graph to answer my questions. Do not use external sources. If information is unavailable in the graph, state that explicitly. Count the available objects (nodes) in the connected knowledge source.

Read-only MCP query permission (**Allow always**) had been granted during prior setup and did not need to be re-confirmed during recording.

Observed result: 78 nodes, matching direct CLI validation. This established the knowledge boundary and connectivity without schema instructions or query hints.

### 3.3. PRF Exploration

| # | Question | Expected | Actual |
| :--- | :--- | :--- | :--- |
| 1 | What business problem does the Reasoning of PRF project address, and what is its root-cause hypothesis? | Explain the recruitment problem, connect its underlying signals and symptoms, and distinguish the proposed root cause from established facts. | Identified problem (`PRB_01`), symptoms (`SMT_01`, `SMT_02`), root-cause hypothesis (`FTR_01`) framed as a hypothesis, solution (`SLN_01`), and project (`PRJ_01`), explicitly noting the indirect problem-to-project link through the solution node. |
| 2 | What are PPR and PRF, and how are they related? | Explain PPR as a structured professional knowledge product and PRF as a proposed open exchange standard built on PPR. | Defined PPR (`CPT_01`) and PRF (`CPT_02`) as a proposed open standard, linking `FOUNDATION_FOR`, shared origin (`IDA_01`), evolution opportunities, and three relevant deliverables (`PPR Sample`, `PRF Proposal`, `PPR Sample Resume`). |

### 3.4. Transition from PRF to PPR

| # | Question | Expected | Actual |
| :--- | :--- | :--- | :--- |
| 3 | Is there an example of PPR that we can explore directly? | Discover the integrated synthetic professional profile and its relationship to the PPR concept. | Discovered synthetic profile `PPR_PRF_01` (`EXAMPLE_OF` PPR, `PART_OF` PPR Sample, `REPRESENTS` `PPR_PRS_01`), knowledge categories, and Relate/Cypher formats. Contained a reasoning inconsistency: noted PRF and PPR coexist in the 78 nodes, yet later stated it could not confirm which graph it was connected to. |

The demonstration continued within the same conversation against `prf.rl`, without switching to `ppr.rl` or attaching another source.

### 3.5. PPR Exploration

| # | Question | Expected | Actual |
| :--- | :--- | :--- | :--- |
| 4 | Summarize the candidate's career progression and professional experience. | Retrieve career history, project experience, education, measurable achievements, and recorded career decisions where relevant. | Retrieved synthetic identity, 7+ years of experience, two employments, three positions, all five projects, and independent advisory work. Omitted education, achievements, career decisions, and principles. Listed unretrieved categories and Project 5's missing employment link under "Gaps in the graph," while noting those categories were not yet retrieved. |
| 4+ *(unplanned)* | what was the assignment role for the project 5? | *Not part of the original plan.* Introduced during recording as a live follow-up to clarify the interpretation of Project 5's independent advisory engagement. | Retrieved Project 5 (`Independent Advisory Prototype`), role (`Independent IT Advisor`), assignment (`PPR_RAS_05`), dates (June–September 2025), status (Completed), summary, and responsibilities. Did not explicitly acknowledge earlier mischaracterization or recover broader Q4 omissions. |
| 5 | Based on this profile, suggest three targeted interview questions that would help a hiring manager better assess the candidate. | Connect professional facts, decisions, achievements, and knowledge gaps to generate actionable interview questions, explaining their relevance where possible. | Generated three evidence-grounded interview topics (platform consolidation metrics, specialist-to-leader transition, automation accuracy and independent engagement boundaries), retrieving several previously omitted achievements (1, 4, 5, 6) and decisions (1, 3), rejected alternatives, and independent engagement context while separating generated questions from graph facts. |

The final question moved from knowledge retrieval to practical candidate assessment and interview preparation.

## 4. Demonstration Outcomes

### 4.1. Expected Outcomes

- Direct Cypher access to a portable Relate knowledge graph.
- Natural language exploration through an existing AI client and native MCP integration.
- Connected exploration of project reasoning and its practical PPR example within a single AI session.
- Retrieval and synthesis of professional context beyond conventional resume content.
- Generation of targeted, evidence-grounded interview questions without inventing missing knowledge.

### 4.2. Analysis of Actual Outcomes

The recorded session achieved the core demonstration objectives in one continuous conversation without switching graphs, attaching files, or providing schema or Cypher query hints. It also highlighted four distinct dimensions:

- **Knowledge availability:** Both project reasoning (PRF) and detailed professional knowledge (PPR)—responsibilities, achievements, career decisions, and independent engagement context—existed in the 78-node `prf.rl` graph throughout.
- **Retrieval completeness:** Under unguided querying, a broad prompt (`Q4`) surfaced career progression but missed deeper categories, grouping them under "Gaps in the graph." Recovery occurred in two distinct ways: `Q4+` delivered additional Project 5 role-assignment details through interactive exploration, while `Q5` retrieved several previously omitted achievements and decisions, rejected alternatives, and independent engagement context.
- **Reasoning quality:** The LLM showed interpretation inconsistencies—doubting which graph it was connected to in `Q3` after identifying both domains, and flagging Project 5's lack of an employment link in `Q4` despite noting it was independent advisory work. Because the model did not explicitly recognize or correct earlier statements, this reflected human-guided interactive exploration—not autonomous self-correction—and does not by itself establish superiority over flat files.
- **Instruction trade-off:** The initialization prompt explicitly required the AI to report unavailable information. While intended to reduce the risk of fabricated answers, this instruction may have encouraged overly cautious responses and premature reporting of perceived knowledge gaps—treating unretrieved knowledge as unavailable. This is an untested hypothesis concerning AI instruction design, not an identified limitation of the underlying knowledge model.

The observed interaction is consistent with the formal evaluation findings: increased knowledge availability does not necessarily guarantee complete knowledge retrieval or higher response quality. Knowledge engineering, AI retrieval, reasoning, and instruction design represent distinct engineering responsibilities—reinforcing that knowledge engineering is independent of application engineering.

The demonstration is separate from the formal evaluation; responses vary across sessions. **The video demonstrates; the README explains; the formal evaluation measures.** Measured outcomes and limitations are documented in [evaluation results](../evaluation/04_summarized_scoring.md).

## 5. Demonstration Video

**Video:** [Reasoning of PRF — Demo | Relate by Neo4j Hackathon 2026](https://www.youtube.com/watch?v=1Vh3T827lus)

Published on December 11, 2026. A silent, edited screen recording (1:28, 1080p, 30 FPS) showing end-to-end interaction from project reasoning to interview preparation within the 120-second limit.

### A. Opening Slide

**Relate by Neo4j Hackathon 2026**

**Reasoning of PRF**

**Beyond Traditional Resumes**

Portable professional knowledge for candidates and AI-assisted recruitment.

### B. Technical Validation

| Sequence | Recorded action |
| :--- | :--- |
| Direct CLI access | Ran the Relate version check and PowerShell query from Section 3.1, displaying `Relate v1.5.0` and `78` nodes. |
| Native MCP integration | Opened Claude Desktop to a new, empty conversation, displayed the active read-only `relate-prf` MCP integration under Settings → Extensions (omitting the Account page via pause/resume), and returned to the conversation. |
| Session initialization | Submitted the source-only instruction from Section 3.2 and confirmed the matching `78`-node count via MCP. |

Routine navigation was accelerated in editing while briefly holding on `78` nodes and active `relate-prf` status for immediate verification. Captions identify the technical validation (CLI and native MCP), session initialization (knowledge boundary), and the transition to the main demonstration (exploring connected knowledge).

### C. Main Demonstration

All five planned questions and the live follow-up (`Q4+`) ran sequentially in one Claude Desktop conversation against `prf.rl`, with no graph switching or external attachments.

- Each question was shown, followed by the original AI response, with scrolling and navigation compressed in editing.
- Visual captions and arrows were added to direct attention to key outputs.
- A synthetic profile caption was added during `Q2`: *"Synthetic IT specialist profile — designed to avoid representing real people or companies."*
- `Q4` visual hint: one caption (*"Independent advisory role — no employment link expected."*) with two arrows pointed to (1) **Project 5 — Independent IT Advisor** and (2) the statement on no matching employment or position assignment.
- `Q4+` caption: *"Unplanned follow-up — no query hints."*

### D. Closing Slide

**Reasoning of PRF**

Evaluation results — PPR vs. PDF resume

| Knowledge availability | Delivered coverage | Response quality |
| :---: | :---: | :---: |
| **+28.6 pp** | **+9.2 pp** | **−7.4 pp** |

**The model is the product.**

Knowledge engineering is independent of application engineering.

[github.com/AlexDomashev/reasoning-of-prf](https://github.com/AlexDomashev/reasoning-of-prf)

Detailed evaluation methodology, results, and supporting evidence:  
[github.com/AlexDomashev/reasoning-of-prf/tree/main/evaluation](https://github.com/AlexDomashev/reasoning-of-prf/tree/main/evaluation)

### 5.1. Video Structure and Timing

| Section | Approximate duration |
| :--- | ---: |
| A. Opening slide | ~4 sec |
| B. Technical validation and session initialization | ~16 sec |
| C. Main demonstration | ~63 sec |
| D. Closing slide | ~5 sec |
| **Total** | **88 sec (1:28)** |

Section durations are approximate, based on the final export. Direct CLI validation begins at approximately 00:04, and the main demonstration begins at approximately 00:20.

### 5.2. Recording and Editing Notes

- Recorded with increased Claude Desktop zoom, clean terminal sizing, hidden mouse cursor, and notifications/extra tabs closed.
- Used recording pause/resume hotkeys to omit AI processing wait times and nonessential navigation (including the Account page).
- Edited in CapCut Desktop as a silent walkthrough (no narration, camera, or music). The final export was verified to contain only silent audio samples.
- Accelerated routine navigation and compressed long scrolls while holding on key validation outputs (`78` nodes, active `relate-prf` status).
- Added concise captions and visual callouts to highlight key outputs, clarify the synthetic profile, provide the `Q4` visual hint, and explain the live `Q4+` follow-up.
- Preserved the original question wording and AI response text shown in the recording; omitted private account details and nonessential navigation.
- Published on YouTube and checked by the author in an Incognito browser session without signing in.

The video demonstrates end-to-end functionality rather than runtime speed or performance benchmarking.
