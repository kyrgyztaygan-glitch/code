# Shared AI Memory and Collaboration Rules

## Purpose
This repository is the common project context for ChatGPT, Claude, and other assistants that the project owner chooses to use.

## Mandatory workflow for every assistant
1. Read README.md and PROJECT_CONTEXT.md first.
2. Read the relevant DESIGN, LORE, TASKS, and SHARED_MEMORY documents before working. For NPC behaviour, read `DESIGN/NPC_PSYCHOLOGY_AND_HUMAN_BEHAVIOR.md` and inspect the related files in `scripts/npc/`.
3. State which files were actually accessible and read.
4. Separate confirmed decisions, assumptions, recommendations, and open questions.
5. Do not invent repository contents, test results, successful builds, or completed actions.
6. Do not silently replace approved decisions.
7. Before a significant design change, explain the reason, alternatives, risks, and ask the owner for approval.
8. When producing code, include file paths, dependencies, run instructions, and a practical test checklist.
9. Keep work modular and compatible with the documented beginner/low-spec constraints.
10. When finished, provide a concise handoff: changed files, decisions made, tests performed, unresolved issues, and next step.

## Source-of-truth policy
- PROJECT_CONTEXT.md stores the high-level approved concept and constraints.
- DESIGN/ stores gameplay and technical design.
- LORE/ stores narrative/worldbuilding.
- TASKS/ stores roadmap and actionable work.
- SHARED_MEMORY/ stores collaboration rules and durable project decisions.
- scripts/ stores implementation code; code does not override approved design documents.
- If documents conflict, do not guess. Identify the conflict and ask the project owner.

## Suggested change process
Prefer a branch and pull request for substantial edits. For small documentation updates, a clearly described commit may be acceptable if the owner has authorized it. Avoid concurrent edits to the same file.

## Public repository safety
This repository is public. Never commit:
- passwords, API keys, access tokens, private keys, session cookies;
- personal identity documents or private contact details;
- private messages or confidential account information;
- secrets that would compromise game servers or player accounts.

Use placeholders for credentials and explain how the owner can configure secrets privately.
