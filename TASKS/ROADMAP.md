# TAYGAN Development Roadmap

This is a staged plan, not a delivery-date promise. Prototype scaffolds exist, but their tests and integrations must be verified before expanding scope.

## Stage 0 — Shared project foundation
- [x] Establish the public canonical repository.
- [x] Create project context, gameplay design, lore and AI workflow documents.
- [x] Record status taxonomy and owner approval rules.
- [x] Consolidate the previous prototype documentation and code into this repository (migration PR in progress).
- [ ] Review and merge the consolidation PR.

## Stage 1 — Prototype integrity and local verification
- [x] Region state / world simulation scaffold.
- [x] Mentor training access-check scaffold.
- [x] Trust Core in-memory scaffold.
- [x] Evidence Registry scaffold.
- [x] EvidenceValidator scaffold.
- [x] Rumor & Knowledge Propagation scaffold.
- [ ] Run all headless Godot tests locally and record exact output/version.
- [ ] Fix parser/runtime/test failures.
- [ ] Add a single integration test for region event → mentor access / NPC information.
- [ ] Review evidence corroboration threshold and all prototype limitations.

## Stage 2 — Minimal playable vertical slice
- [ ] One small test area.
- [ ] One playable character, third-person camera and movement.
- [ ] Basic action-combat loop.
- [ ] One enemy with simple behavior.
- [ ] Health/resource UI.
- [ ] One NPC with dialogue and a small daily schedule.
- [ ] One simple quest or world event.
- [ ] Profile frame time, memory, load time and input latency on modest hardware.

## Stage 3 — Living-world foundations
- [ ] Define NPC data model: identity, biography, personality, goals, routine, relationships, knowledge and secrets.
- [ ] Define organization model: membership, leadership, goals, resources, allies, rivals and internal conflict.
- [ ] Connect authoritative world events to observations and individual NPC knowledge.
- [ ] Add bounded NPC-to-NPC interaction and low-tick background simulation.
- [ ] Prototype local economy and caravan consequences.
- [ ] Keep trust, public reputation, faction standing, fame, wanted status and bounty separate.

## Stage 4 — Investigation and evidence workflow
- [ ] Implement InvestigationCase and InvestigationService.
- [ ] Distinguish event-established from culprit-proven.
- [ ] Define INCONCLUSIVE, CONFLICTED, RESOLVED_GUILTY and FAILED outcomes.
- [ ] Penalize only proven intentional fabrication/knowingly false accusation, not honest mistakes or insufficient evidence.
- [ ] Apply trust/reputation consequences only after authoritative, idempotent verdicts.
- [ ] Integrate evidence provenance and validator results.

## Stage 5 — RPG progression, races and mentors
- [ ] Finalize first playable talent branches.
- [ ] Build practical mentor training as a Candidate system.
- [ ] Prototype cross-cultural learning without hard race locks.
- [ ] Define progression rates, respec rules and balance telemetry.

## Stage 6 — Multiplayer proof of concept
- [ ] Confirm ENet or an alternative after a technical comparison/prototype.
- [ ] Dedicated server and server-authoritative movement/combat.
- [ ] Interest management / spatial filtering.
- [ ] Persistence and idempotent economy operations.
- [ ] Security and abuse review.
- [ ] Load test; do not treat party-size or 50+ client targets as guarantees.

## Stage 7 — World, economy and content expansion
- [ ] First race starting region and a second test region.
- [ ] Central settlement, first dungeon and caravan route.
- [ ] Crafting/merchant loop and bounded regional economy.
- [ ] Player settlement governance proposal.
- [ ] Order of the Black Veil and other factions.
- [ ] Expand world only after profiling and operational-cost review.

## Stage 8 — Production readiness
- [ ] Account security and recovery.
- [ ] Backups and disaster recovery.
- [ ] Moderation, reporting and privacy review.
- [ ] Anti-cheat and authoritative validation.
- [ ] Hosting, observability, incident response and cost plan.
- [ ] Closed testing, bug triage and release plan.

## Immediate next actions
1. Complete and review the consolidation PR.
2. Clone this public repository and run the Godot headless tests locally.
3. Return the exact console output and Godot version so failures can be fixed from evidence, not assumptions.
