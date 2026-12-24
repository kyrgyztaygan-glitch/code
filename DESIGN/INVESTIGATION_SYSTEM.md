# TAYGAN — Investigation and Evidence System

**Status:** Candidate design. This document records a proposed investigation workflow; it does not approve final penalties, thresholds or balance.

## 1. Responsibility boundaries

- World Event Registry (future): records what actually happened.
- NPC Observation / Knowledge (future): records what an NPC perceived or learned.
- Evidence Registry: stores evidence and provenance.
- EvidenceValidator: evaluates authenticity, structured claims, contradictions and independent corroboration.
- InvestigationService (future): manages cases and applies an outcome only after its rules are met.
- Trust / Reputation services: receive consequences from an authoritative case outcome, not from raw accusations or rumors.

Evidence validation is not a verdict. An event being established is not the same as proving a specific person caused it.

## 2. Case state direction

Candidate states:
- OPEN
- COLLECTING
- REVIEW
- INCONCLUSIVE
- CONFLICTED
- RESOLVED_GUILTY
- FAILED
- REOPENED

State transitions must be explicit. A case cannot jump directly from an unreviewed draft to a guilty resolution. A closed case may return only through a deliberate REOPENED transition with a recorded reason and revision.

## 3. Outcome matrix — Candidate

| Outcome | Meaning | Trust / reputation consequence |
|---|---|---|
| INCONCLUSIVE | Not enough reliable evidence to decide | No trust penalty or reward. |
| CONFLICTED | Material evidence directly contradicts other evidence | No trust penalty or reward; request further investigation. |
| RESOLVED_GUILTY | Event established and specific suspect's responsibility proven | Apply configured consequences to relevant NPC/faction relationships once. |
| FAILED | Proven intentional evidence fabrication or knowingly false accusation | Apply a proportionate penalty only when intent is established. |

Insufficient evidence, an honest mistake, a mistaken memory or conflicting testimony must not automatically be treated as malicious fabrication.

## 4. Required proof distinctions

The service must track separately:
1. whether the underlying event happened;
2. whether the evidence is authentic and properly sourced;
3. whether the suspect is linked to the event;
4. whether the suspect's culpability is established under the case rules.

Association with a cult, guild or other organization is not proof of participation in a particular crime.

## 5. Trust consequences

- Trust effects are applied only after an authoritative case outcome.
- Each outcome's effects must be idempotent and applied once per case revision.
- A reopened case creates a new review revision; previous effects must be traceable and safely reconciled rather than blindly applied again.
- A simple case_id + player_id + status key may be insufficient after reopening. Production keys should include an explicit case revision or outcome transaction ID.
- Trust with an individual NPC, community reputation and faction standing remain separate.

## 6. Candidate implementation files

Proposed future modules:
- src/investigation/investigation_case.gd
- src/investigation/investigation_service.gd
- data/investigation/investigation_rules.json
- tests/investigation/test_investigation_service.gd

These files are not included in the current migration because the InvestigationService has not yet been implemented. Do not create an empty scaffold and describe it as functional.

## 7. Security and audit requirements

In a networked game, only the authoritative server may add trusted evidence, mark evidence verified, change case state, issue outcomes or apply trust consequences. All state transitions and consequences need audit records. Client-provided evidence metadata, timestamps and verdicts are untrusted until validated.
