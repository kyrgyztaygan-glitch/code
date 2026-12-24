# TAYGAN — MMORPG Project Hub

This is the **canonical public repository** and shared source of truth for TAYGAN. ChatGPT, Claude and other assistants working on the project must use this repository rather than maintaining separate competing project memories.

## Start here

1. [PROJECT_CONTEXT.md](PROJECT_CONTEXT.md) — project vision, approved decisions, constraints and open questions.
2. [DESIGN/GAME_DESIGN.md](DESIGN/GAME_DESIGN.md) — gameplay pillars and core design.
3. [docs/gdd/systems.md](docs/gdd/systems.md) — detailed gameplay systems and progression.
4. [docs/gdd/world-life-cycle.md](docs/gdd/world-life-cycle.md) — autonomous world and regional event loop.
5. [DESIGN/LIVING_WORLD_AND_NPC_AUTONOMY.md](DESIGN/LIVING_WORLD_AND_NPC_AUTONOMY.md) — NPC agency, hidden identities and organizations.
6. [DESIGN/WORLD_EXPLORATION_AND_CREATURES.md](DESIGN/WORLD_EXPLORATION_AND_CREATURES.md) — exploration, dragons, dungeons and content candidates.
7. [DESIGN/INVESTIGATION_SYSTEM.md](DESIGN/INVESTIGATION_SYSTEM.md) — proposed investigation workflow.
8. [LORE/WORLD_LORE.md](LORE/WORLD_LORE.md) — worldbuilding and narrative constraints.
9. [SHARED_MEMORY/AI_WORKFLOW.md](SHARED_MEMORY/AI_WORKFLOW.md) — collaboration rules.
10. [SHARED_MEMORY/DECISION_REGISTER.md](SHARED_MEMORY/DECISION_REGISTER.md) — durable decision statuses.
11. [TASKS/ROADMAP.md](TASKS/ROADMAP.md) — development stages.

## Technical and implementation docs

- docs/tech/architecture.md — Godot, networking, data integrity and rendering architecture.
- docs/tech/system-requirements.md — preliminary target devices and performance goals.
- docs/tech/world-simulation-architecture.md — region simulation scaffold.
- docs/tech/mentor-training.md — mentor access prototype.
- docs/evidence-validation.md — evidence provenance and validation prototype.
- docs/rumor-knowledge-propagation.md — NPC information propagation.
- docs/testing/verification-status.md — actual test status and commands.
- src/, data/, tests/ — prototype code, configuration and test scripts.

## Current prototype scope

The repository contains early Godot 4/GDScript scaffolds for world simulation, mentors, trust, evidence validation and rumor propagation. They are not a complete game or production MMO backend. The Godot tests have not been confirmed as executed; see the verification log.

## Mandatory rules for AI contributors

- Treat this repository as the single canonical source of truth.
- Read the context, workflow and relevant design documents before editing.
- Preserve existing decisions and distinguish Approved, Candidate, Experimental, Target and Research.
- Never claim a test, build, commit or migration succeeded unless the tool result confirms it.
- Prefer a dedicated branch and pull request for substantial work.
- Do not overwrite existing project material without checking it.
- Do not commit passwords, API keys, access tokens, private keys, session cookies or private personal data.

## Public repository notice

This repository is public. All content committed here is visible to the public. Use placeholders for credentials and keep all secrets outside Git.
