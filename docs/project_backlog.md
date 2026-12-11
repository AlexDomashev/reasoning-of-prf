# Reasoning of PRF — Project Backlog

This document captures the project delivery history, human-AI collaboration, implementation activities, and artifacts produced throughout the development of the project.
It provides transparency into the project execution process, from initial conceptual reasoning to final implementation, evaluation, and publication.

## Terminology

- DADA — Data Architect Digital Assistant
- KG — Knowledge Graph
- MCP — Model Context Protocol
- PRF — Personal Record Format
- PPR — Personal Profile Record

## Team Composition

The project was delivered by a single human author in collaboration with multiple AI assistants, each contributing distinct capabilities and perspectives throughout the project lifecycle.

| Member | Role | Comments |
| :--- | :--- | :--- |
| [DA](https://github.com/AlexDomashev/) | Author | Conceptual design, architectural decisions, implementation, and coordination |
| [DADA](mailto:da.digital.assist@gmail.com) | Digital Representative | Dedicated identity for project implementation and testing |
| [DA-GPT](https://chatgpt.com/) | AI assistant | Design review, architectural reasoning, content development, and evaluation design |
| [DA-Claude](https://claude.ai/) | AI assistant | Independent reviews, implementation assistance, and evaluation design |
| [DADA-Gemini](https://gemini.google.com/) | AI assistant | Research, design review, architectural reasoning, content development, evaluation design, and score consolidation |
| [DADA-GPT](https://chatgpt.com/) | AI assistant | Independent evaluation scoring |
| [DADA-Claude](https://claude.ai/) | AI assistant | Evaluation questions and independent evaluation scoring |

## Timeline

The timeline captures key milestones, from the original conceptual idea and the decision to participate in the hackathon to implementation, evaluation, and final submission.

| Phase | Period | Event | Details |
| :--- | :--- | :--- | :--- |
| Initiation | 11-Nov-2026 | Hackathon announcement | Initially missed due to professional commitments |
| Initiation | 20-25-Nov-2026 | Conceptual idea | Problem identified, root cause hypothesis formulated, and the concept of a personal professional knowledge graph established |
| Initiation | 25-Nov-2026 | DADA onboarding | Secondary account created to evaluate Gemini 4, support personal projects, and isolate experimental AI activities from the primary account |
| Initiation | 29-30-Nov-2026 | Hackathon decision | Hackathon discovered, Relate documentation reviewed, and initial project implementation ideas formulated |
| Initiation | 01-Dec-2026 | Hackathon registration | Registered for the hackathon to implement and validate the previously established concept |
| Implementation | 01-04-Dec-2026 | Planning | High-level project plan, PPR conceptual model, local backlog structure, question-driven KG design, and preliminary demonstration scenario |
| Implementation | 05-07-Dec-2026 | Prototyping | PPR v01–v02, PRF conceptual model, Relate artifacts v01, AI integration experiments, and evaluation approaches |
| Implementation | 08-10-Dec-2026 | Development | PPR v03, PRF v01–v03, Relate artifacts v02–v03, native AI integrations, evaluation methodology, comparative evaluation, and cross-model scoring |
| Implementation | 09-10-Dec-2026 | Release preparation | Public repository structure, documentation finalization, DADA YouTube channel, and demonstration recording |
| Implementation | 11-Dec-2026 | Release | End-to-end validation, final artifact publication, demonstration publishing, and hackathon submission |

## Local Backlog

The local backlog represents the artifacts created, generated, and maintained throughout the project lifecycle.
Two storage environments were utilized:
- Local drive (primary) — technical implementation, prototype experiments, artifact generation, evaluation, and release preparation.
- Google Drive (secondary) — collaborative knowledge exchange across AI assistants, conceptual design, planning, and decision records, periodically updated from local.

The Public repo indicator identifies artifacts selected for publication in the public GitHub repository.
The local folder structure and file content do not necessarily correspond to the published repository artifacts.

### Status Legend

- Created — manually by author
- Generated — by AI assistant with author prompts
- Uploaded — manually by author from personal portfolio
- Maintained — continuously updated during project execution

| Path | Type | Status | Completion Date | Public repo | Comments |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 00_input | Folder | Created | 2026-12-02 | N | Cross-assistant knowledge exchange |
| 00_input\Neo4j Hackathon information | File | Generated | 2026-12-02 | N | Hackathon details, rules, evaluation criteria, and reference links |
| 00_input\KG_design_principles_v03 | File | Uploaded | 2026-12-02 | N | Personal KG design principles, partially reflected in development_rules |
| 00_input\personal_resume | File | Uploaded | 2026-12-06 | N | Personal resume used as a document layout reference |
| 01_docs | Folder | Created | 2026-12-02 | N | Cross-assistant knowledge exchange |
| 01_docs\00_high_level_plan | File | Generated | 2026-12-02 | N | Initial project plan and implementation approach |
| 01_docs\01_ppr_conceptual_model | File | Created | 2026-12-04 | N | Conceptual design of the PPR knowledge model |
| 01_docs\02_human_ai_workflows | File | Generated | 2026-12-04 | N | Human-AI collaboration workflows |
| 01_docs\03_01_demo | File | Generated | 2026-12-04 | N | Preliminary demonstration scenario |
| 01_docs\03_0N_section | Files | Generated | 2026-12-04 | N | Question-driven KG design, one file per model section |
| 01_docs\04_prf_conceptual_model | File | Created | 2026-12-05 | N | Conceptual design of the PRF reasoning model |
| 01_docs\05_project_backlog | File | Maintained | 2026-12-11 | Y | Project delivery history and artifact publication record |
| 01_docs\06_execution_plan | File | Maintained | 2026-12-11 | Y | Phased execution plan, milestones, status tracking, and critical path |
| 01_docs\99_decision_log | File | Maintained | 2026-12-11 | N | Decision records, cross-assistant knowledge exchange, reduced context preparation time and token consumption |
| 02_cypher | Folder | Created | 2026-12-04 | N | Local development repository |
| 02_cypher\00_development_rules | File | Generated | 2026-12-08 | Y | Cypher development standards, GQL alignment rules, and schema constraint rationale |
| 02_cypher\01_0N_ppr_versions | Files | Maintained | 2026-12-07 | N | Incremental versions (v01–v02) of the PPR knowledge model |
| 02_cypher\02_0N_prf_versions | Files | Maintained | 2026-12-10 | N | Incremental versions of the PRF reasoning model |
| 02_cypher\03_faq | File | Maintained | 2026-12-06 | N | Frequently asked questions supporting question-driven KG design, excluded from final version |
| 02_cypher\04_ppr_v03 | File | Maintained | 2026-12-10 | Y | Final Cypher representation of the synthetic PPR profile |
| 02_cypher\05_prf_v03 | File | Maintained | 2026-12-10 | N | Final Cypher representation of the PRF reasoning model |
| 02_build | Folder | Created | 2026-12-06 | N | Relate artifact generation and AI integration experiments |
| 02_build\0N_scripts | Files | Maintained | 2026-12-10 | N | PowerShell and other scripts to generate and serve Relate databases |
| 02_build\ppr.rl | Database | Maintained | 2026-12-10 | Y | Standalone synthetic professional knowledge graph |
| 02_build\prf.rl | Database | Maintained | 2026-12-10 | Y | Integrated PRF reasoning graph linked with PPR sample |
| 02_build\python-cli | Files | Generated | 2026-12-06 | N | Experimental Relate integration using Python, LLM API, and CLI |
| 02_build\python-cli\0N_iteration | Files | Maintained | 2026-12-09 | N | Preliminary integration experiments, excluded from formal evaluation |
| 02_build\gemini-cli | Files | Generated | 2026-12-07 | N | Native Relate integration with Gemini CLI |
| 02_build\gemini-cli\0N_iteration | Files | Maintained | 2026-12-09 | N | Functional evidence of application-independent knowledge consumption, excluded from formal evaluation |
| 02_build\gemini-cli\prompts.md | File | Generated | 2026-12-09 | N | Vendor-independent instructions for AI-assisted KG exploration |
| 02_build\claude-desktop-mcp | Integration | Maintained | 2026-12-10 | N | Native Relate MCP integration and configuration |
| 02_build\claude-desktop-mcp\0N_iteration | Files | Maintained | 2026-12-09 | N | Preliminary MCP integration validation, excluded from formal evaluation |
| 03_evaluation | Folder | Created | 2026-12-07 | N | Formal evaluation, cross-model scoring, and consolidated results |
| 03_evaluation\README.md | File | Generated | 2026-12-10 | Y | Evaluation artifact index and recommended reading order |
| 03_evaluation\PPR_Sample_Resume.pdf | File | Generated | 2026-12-09 | Y | Conventional resume derived from the synthetic PPR profile, used as the comparative evaluation baseline |
| 03_evaluation\00_evaluation_methodology | File | Generated | 2026-12-10 | Y | Evaluation scenarios, execution methodology, scoring criteria, and limitations |
| 03_evaluation\00_evaluation_reference | File | Generated | 2026-12-10 | Y | Consolidated expected knowledge reference |
| 03_evaluation\01_0N_prf_questions | Files | Maintained | 2026-12-10 | Y | Questions for PRF project knowledge exploration |
| 03_evaluation\02_0N_ppr_pdf_questions | Files | Maintained | 2026-12-10 | Y | Common questions for comparative professional knowledge evaluation |
| 03_evaluation\0N_ppr_iteration_mcp | Files | Generated | 2026-12-10 | Y | Scenario 1, Track 1: professional knowledge evaluation using the PPR graph |
| 03_evaluation\0N_ppr_iteration_pdf | Files | Generated | 2026-12-10 | Y | Scenario 1, Track 2: professional knowledge evaluation using the traditional PDF resume |
| 03_evaluation\0N_prf_iteration_mcp | Files | Generated | 2026-12-10 | Y | Scenario 2: PRF project knowledge exploration |
| 03_evaluation\03_0N_claude_scoring | Files | Generated | 2026-12-10 | Y | Evaluation scorecards generated by Claude Web |
| 03_evaluation\04_0N_gpt_scoring | Files | Generated | 2026-12-10 | Y | Evaluation scorecards generated by GPT Web |
| 03_evaluation\06_0N_summarized_scoring | Files | Generated | 2026-12-10 | Y | Consolidated evaluation results, reviewer agreement, and deviations (visual dashboard omitted due to time constraints) |
| 04_release | Folder | Created | 2026-12-09 | N | Final repository preparation and submission artifacts |
| 04_release\README.md | File | Generated | 2026-12-10 | Y | Project documentation derived from PRF and aligned with hackathon requirements |
| 04_release\conceptual_model | File | Generated | 2026-12-10 | Y | Final PPR conceptual model documentation |
| 04_release\setup_instructions | File | Generated | 2026-12-10 | Y | Step-by-step instructions for consuming portable Relate artifacts via CLI, Neo4j Desktop, and Claude Desktop MCP |
| 04_release\demo_scenario | File | Generated | 2026-12-10 | Y | Demonstration scenarios and reproduction instructions |
| 04_release\demo_video | Video | Created | 2026-12-10 | N | Recorded demonstration published externally on YouTube and referenced from the repository |
| 04_release\submission_checklist | File | Maintained | 2026-12-11 | N | Final artifact validation, reproducibility checks, and hackathon submission requirements |