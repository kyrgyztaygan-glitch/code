# TAYGAN — Rumor & Knowledge Propagation

**Core information-flow principles:** Approved (2026-12-24).  
**Implementation:** Candidate prototype; not production-ready.

## 1. Approved principle

Information in TAYGAN spreads through NPC social connections; it does not appear in every NPC's knowledge simultaneously. Each NPC has an individual picture of the world based on direct observations, received information, source history and personal credibility judgments.

The player is not globally announced when an event happens. An NPC can know only what they observed or plausibly learned through an available information channel.

## 2. Event-to-knowledge pipeline

World event → direct observations → individual knowledge records → social transmission → detail distortion → NPC/faction reactions.

1. **World event:** a world system records what actually happened, with a stable event ID and authoritative event data.
2. **Observation:** an NPC witness receives only details they could perceive. Seeing a person does not automatically reveal their name.
3. **Knowledge record:** the observer keeps a version tied to the originating event and source.
4. **Transmission:** information passes through a valid social connection or a separately defined channel (guard report, guild courier, official document, informant network).
5. **Distortion:** each retelling may reduce precision, omit details or introduce uncertainty. The prototype reduces per-detail precision; it does not yet invent replacement facts.
6. **Reaction:** NPCs and organizations react to the version they know, source confidence, goals, loyalties, resources and interests.

## 3. Different NPCs, different knowledge

- A direct witness may retain precise details even if socially isolated.
- A street merchant with few contacts may hear only a vague version.
- A well-connected official may receive several reports and have broader coverage, but rank does not guarantee truth or accuracy.
- A guard may receive a more precise account from a witness or official report.
- NPCs may retain conflicting versions of the same event.
- High connectivity increases potential reach, not automatic reliability.
- A direct meeting with an informed witness can provide more precise information than a long chain of retellings.
- Social status affects access to channels and people; introductions do not transfer personal trust.

## 4. Distortion model

The prototype tracks detail precision separately for identity, appearance, action, location and time.

Each transmitted version keeps originating event ID, unique rumor ID and parent rumor ID, original observer/sender/recipient NPC IDs, hop count, details, per-detail precision, confidence and creation time.

Current deterministic per-hop retention values are engineering test values, not final balance and not probabilities that a claim is true. Future distortion should account for NPC memory, personality, channel quality, incentives, time, distance, culture and deliberate deception. A transmission may preserve details; distortion is possible, not mandatory.

The prototype lowers precision while preserving the literal detail until precision falls below a minimum. It does not yet paraphrase, substitute, fabricate or semantically reinterpret details.

## 5. Actions, fame and bounties

The underlying world event and its consequences are separate from what the population knows about it. Potential reactions depend on event scale, actual consequences, witnesses, records, affected groups and faction goals.

A good action can remain unknown; a harmful action can become public quickly; either can be misreported. These are contextual outcomes, not fixed morality scripts.

The wanted/bounty system should be organization-specific, not one universal number. Keep separate:
- **Fame/awareness:** how widely an event or player identity is known.
- **Reputation:** how a particular community evaluates actions.
- **Wanted status:** whether a particular organization actively seeks the player.
- **Bounty:** resources offered by a particular organization for capture or reliable information.

A bounty requires the organization to learn enough to identify/describe the target and decide to spend resources. Rumor alone is not proof of a specific crime. Different organizations may assign opposite value to the same deed.

## 6. Boundaries with Trust and Evidence

- A rumor is a knowledge object, not verified evidence.
- A direct observation can create a witness account; it does not automatically prove every interpretation.
- Evidence Registry stores provenance separately.
- EvidenceValidator evaluates configured validation rules; it does not determine guilt.
- InvestigationService must distinguish an event occurring from proving a specific actor caused it.
- Association with a faction is not proof of participation in a specific crime.
- NPC trust, public reputation, faction standing and rumor confidence remain distinct.
- Meeting or befriending one NPC does not transfer that NPC's trust or knowledge to contacts.

## 7. Prototype implementation

- src/rumors/rumor_record.gd — one version of information about an event.
- src/rumors/npc_knowledge_profile.gd — per-NPC knowledge store; preserves multiple versions.
- src/rumors/rumor_propagation_service.gd — social-connection checks and per-hop precision decay.
- data/rumors/rumor_rules.json — Candidate tuning and principle metadata.
- tests/rumors/test_rumor_propagation.gd — headless tests.

Run:

    godot --headless --path . --script res://tests/rumors/test_rumor_propagation.gd

## 8. Limitations and next stages

This is an in-memory local prototype: no persistence, production networking/security boundary, authoritative World Event Registry integration, faction intelligence channels, individualized memory decay, semantic paraphrasing, bounty calculation, UI or full Trust/Evidence/Investigation integration.

Next: connect authoritative world events, implement source/channel provenance, add faction communication routes, then design organization-specific awareness and bounty decisions. Profile performance before scaling; distant NPCs should use low-tick or aggregated propagation.
