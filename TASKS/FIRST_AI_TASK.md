# First Task for a New AI Assistant

You are joining TAYGAN. This public repository is the canonical shared source of truth.

## Required reading

Read, in order:
1. \`README.md\`
2. \`PROJECT_CONTEXT.md\`
3. \`SHARED_MEMORY/AI_WORKFLOW.md\`
4. \`SHARED_MEMORY/DECISION_REGISTER.md\`
5. The relevant gameplay, lore, technical and task documents.

## First task

Audit the repository state and prepare a concise engineering handoff:
- list the current prototype modules and their dependencies;
- identify which tests exist and which have actually been run;
- identify code/documentation mismatches and known defects;
- propose the smallest next implementation step;
- preserve all decision statuses and owner approval boundaries.

## Constraints

- Godot 4 and GDScript are the approved baseline for the first prototype.
- Compatibility Renderer is the initial local baseline.
- ENet and PostgreSQL remain Candidates.
- Do not start a large new codebase or redesign the architecture without approval.
- Do not claim successful tests/builds without actual execution output.
- Do not add secrets to this public repository.
