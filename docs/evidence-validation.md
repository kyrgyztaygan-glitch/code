# Evidence Validation — Stage 3

**Status: Candidate prototype.** This document describes validation mechanics for review; it does not approve final gameplay thresholds or truth scoring.

## Responsibility boundary

EvidenceRegistry stores submitted evidence. EvidenceValidator evaluates provenance, claim metadata, contradictions and corroboration. InvestigationService (future stage) consumes the report and manages case workflow. EvidenceValidator never decides guilt or issues a verdict.

## Structured claims

Each evidence record may include:
- claim_key: normalized fact category, such as caravan_departure_time;
- claim_value: normalized asserted value, such as 12:00;
- claim_scope: entity/event scope, such as caravan-7;
- source_group_id: provenance group used to prevent echo-chamber corroboration.

Claims are compared only when both claim_key and claim_scope match. Different values produce a conflict report; the validator does not choose which source is correct.

## Hybrid verification policy — Candidate

- **Item:** may be verified without witnesses only when the source is known/authentic and the server-provided item registry confirms the referenced item_instance_id exists and is authentic.
- **Document:** may be verified without witnesses only when the source is known/authentic and its official signature is validated by trusted server logic.
- **Testimony, rumor, event:** a target record requires at least **one additional independent source group** confirming the same scoped claim. The target record's own group plus one different group means two distinct groups in total. Repeated accounts within one group count as one group.
- Unknown or unauthentic sources are rejected.
- A conflicting claim blocks automatic verification for affected evidence.

The category policy and coefficients are Candidate. Source and item registries must be built by trusted server services, never accepted directly from client payloads.

## Verification state

The validator applies the verified flag through a registry-facing method. This is an architectural boundary for the prototype, not a security boundary against arbitrary local code. In production, only the authoritative server process may mutate verification state; clients receive read-only results.

## Reliability

Catalog reliability is descriptive prototype metadata, not a probability that a claim is true. This stage does not calculate a combined truth score or use reliability to override contradictions.

## Known limitations

- In-memory only; no persistence or audit history.
- Source/item registries are injected test doubles.
- Claim values must be normalized by the caller; semantic interpretation (time zones, approximate times, aliases) is not implemented.
- Conflict detection is exact string comparison within matching claim key and scope.
- No investigation verdict, reputation change or faction-trust update is performed.
- The rules JSON documents Candidate policy; prototype logic is explicit pending future data-driven configuration.
- The prototype's local public method for setting verification is not a production security boundary.
