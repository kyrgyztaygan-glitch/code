# Shared AI Memory and Collaboration Rules

## Canonical source

This repository — \`kyrgyztaygan-glitch/code\` — is the **only canonical shared project repository** for TAYGAN. ChatGPT, Claude and other assistants must read from and write to this repository. Do not create or continue parallel sources of truth in another repository.

## Mandatory workflow

1. Read \`README.md\`, \`PROJECT_CONTEXT.md\`, \`SHARED_MEMORY/AI_WORKFLOW.md\` and \`SHARED_MEMORY/DECISION_REGISTER.md\`.
2. Read the relevant \`DESIGN/\`, \`LORE/\`, \`TASKS/\` and \`docs/\` files before changing a system.
3. Check the current branch, latest commit and existing file content before writing.
4. State which files were actually accessed.
5. Separate confirmed decisions, assumptions, recommendations and open questions.
6. Preserve the status of every decision. Do not promote Candidate, Experimental, Target or Research to Approved without the owner's explicit approval.
7. For a major design change, explain rationale, alternatives, risks and ask the owner before changing the decision status.
8. For code, provide exact paths, dependencies, run commands and a test checklist.
9. Never claim tests/builds passed unless actually executed and confirmed.
10. Finish with a handoff listing changed files, commits/PRs, tests actually run, unresolved issues and next step.

## Source-of-truth map

- \`PROJECT_CONTEXT.md\` — high-level concept, constraints, current technical direction and open questions.
- \`DESIGN/\` — gameplay and world-system design.
- \`LORE/\` — narrative and worldbuilding.
- \`SHARED_MEMORY/DECISION_REGISTER.md\` — decision statuses and durable owner-approved choices.
- \`SHARED_MEMORY/AI_WORKFLOW.md\` — collaboration rules.
- \`TASKS/\` — roadmap and actionable tasks.
- \`docs/\` — detailed specifications, technical notes and verification records.
- \`src/\`, \`data/\`, \`tests/\` — implementation scaffolds and tests.

If two documents conflict, do not guess. Identify the conflict and resolve it with the project owner. Update cross-references when moving or renaming documents.

## Git workflow

- Use a descriptive feature branch for substantial work.
- Prefer pull requests into \`main\`; keep the PR focused and describe what is and is not included.
- Do not merge a PR or delete a branch unless the owner explicitly authorizes that action.
- Before updating a file, fetch its latest content and blob SHA.
- Avoid concurrent writes to the same path.
- Never force-push or rewrite shared history.

## Public repository safety

This repository is public. Never commit:
- passwords, API keys, access tokens, private keys, session cookies or recovery codes;
- personal identity documents, private contact details or confidential messages;
- production server credentials, database URLs containing secrets or private player data.

Use placeholders and explain how the owner can configure secrets privately.
