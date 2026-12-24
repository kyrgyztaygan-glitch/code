# TAYGAN — Architecture of Living-World Simulation

**Status:** technical specification for the first prototype.  
**Engine:** Godot 4. **Language:** GDScript.

## 1. Scope

The first stage is a local prototype of regional state. It tests data structure and event flow; it is not an MMO server, has no network security and does not persist data between runs.

Current decisions:
- Godot 4 and GDScript are Approved.
- Server-authoritative architecture is the intended multiplayer direction.
- Low-Tick Simulation for distant NPCs is Approved.
- ENet remains Candidate.
- PostgreSQL remains Candidate for the first network prototype.
- Local offline mechanics tests can run without a database.

## 2. Data flow

Player/NPC action → World event → Region state transition → Snapshot/Signals → UI or other systems.

Combat, trade, NPC and dungeon systems should publish events through a shared contract. They should not directly mutate one another's internal fields.

## 3. Prototype components

### RegionState

Minimal state for one region: region_id, threat_level, trade_pressure, security_level and revision. Threat, trade pressure and security are prototype aggregates, not final gameplay formulas.

### WorldSimulation

Registers regions, validates event inputs, applies state transitions, returns snapshots and emits change signals. The local prototype is a Node. In multiplayer, equivalent authoritative logic must run on the server.

## 4. Event contract

Base fields: event_type, region_id, payload and occurred_at_unix (local prototype timestamp).

Network version will need a server event ID, idempotency key, actor/source ID, schema version, server timestamp, correlation ID and audit data. Clients must not set authoritative timestamps or final state.

## 5. Initial event types — Experimental

- caravan_ambushed;
- bandit_camp_cleared;
- caravan_arrived.

Each type changes only a limited set of regional aggregates. Unknown event types are rejected without state mutation.

## 6. Idempotency

The local scaffold does not yet guarantee durable event uniqueness. In a network implementation, each critical event/operation needs a server-validated unique ID or idempotency key. Validation, state mutation and key persistence must be atomic. In-memory checks are not sufficient across restarts or multiple server processes.

## 7. Next technical stages

1. Add unit tests for RegionState transitions.
2. Add a Godot test scene that displays snapshots.
3. Add an NPC schedule adapter that publishes events rather than mutating regions directly.
4. Add a simple trade model.
5. Add local save/load.
6. Only then move logic to a dedicated server and design the network protocol.

## 8. Limitations

No performance guarantee without profiling; no multiplayer synchronization; no permanent persistence; no final economy or dynamic-difficulty formula. UI must not own world state.
