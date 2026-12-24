# TAYGAN — Repository Consolidation Status

**Destination:** public canonical repository, kyrgyztaygan-glitch/code.  
**Migration branch:** migration/taygan-consolidation.  
**Base:** main.  
**Status:** migration prepared in a pull request; not yet merged.

## What is being consolidated

The previous working repository contained a set of design documents and prototype modules, including work that was still in open draft pull requests. The consolidated snapshot brings the latest staged files into the canonical public repository while preserving prototype status and known limitations.

## Migrated design and technical documents

- Project context and repository workflow.
- Gameplay systems and progression.
- Living-world life cycle and regional simulation architecture.
- NPC rumor and knowledge propagation.
- Mentor training.
- Trust and evidence validation.
- Preliminary system requirements.
- Godot verification log.

## Migrated prototype modules

- RegionState and WorldSimulation.
- MentorTrainingService and mentor catalog.
- TrustProfile and TrustService.
- EvidenceRecord, EvidenceRegistry and EvidenceValidator.
- RumorRecord, NpcKnowledgeProfile and RumorPropagationService.
- JSON catalogs/rules and headless test scripts.

## Important correction during migration

The indirect evidence corroboration rule was corrected to match the owner's prior decision: the target evidence record's source group plus **one additional distinct authentic source group** is sufficient for the prototype's corroboration check. The validator's prior threshold required two additional groups even though it counted only groups different from the target group. The code, JSON rule and documentation in this migration branch now state the one-additional-group rule.

This correction has not been run in Godot yet. The test remains NOT RUN until local execution confirms it.

## Preserved limitations

- The prototypes are in-memory and are not production-ready.
- No complete MMO client/server, persistence, production security or world-scale simulation is included.
- No test is reported as passing unless actual Godot output is recorded.
- InvestigationService and the complete investigation state machine are not implemented.
- Semantic rumor rewriting, faction communication channels and bounty calculation are not implemented.

## Review and merge

Review the migration PR before merging. This branch does not alter main until the PR is merged. The previous working repository is not deleted or modified by this migration.
