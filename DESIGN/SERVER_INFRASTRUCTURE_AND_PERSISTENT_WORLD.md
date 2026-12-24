# TAYGAN — Server Infrastructure and Persistent World

**Status:** approved architectural direction; implementation and provider selection pending.  
**Date:** 2026-12-24

## 1. Goal

TAYGAN is intended to run as one persistent shared game world for PC and mobile. The world must continue to progress when an individual player, or even all players, are offline. The game must not depend on the owner's personal computer being powered on.

This document records the approved direction, not a claim that production servers already exist.

## 2. Core principles

1. One persistent shared world, not unrelated copies for each platform.
2. Target 24/7 operation, including periods with zero connected players.
3. NPCs, settlements, organisations, regional economies, and dungeon states can progress without player presence.
4. PC and mobile clients connect to authoritative server services and share gameplay state.
5. Server authority governs accounts, character progression, inventory, currency, combat outcomes, important NPC/world state, and purchases.
6. The architecture should support horizontal expansion by region/service as population grows.
7. Keep provider-specific code isolated so migration between cloud providers remains possible.
8. Backups, monitoring, logs, recovery procedures, and security are requirements, not optional launch extras.
9. Start with a low-cost development/test environment; production hosting requires a separately approved budget.
10. Never promise unlimited players or uninterrupted availability. Capacity and reliability must be measured and load-tested.

## 3. Logical architecture

- **Client applications:** PC and mobile presentation, input, audio, UI, local effects, interpolation and prediction where appropriate. Clients do not decide authoritative outcomes.
- **Gateway/session layer:** authentication, connection management, routing, rate limits, and protocol validation.
- **Authoritative game simulation:** player movement/combat validation, interactions, parties, instances, and regional gameplay.
- **Persistent-world simulation:** event scheduling and state transitions for NPCs, households, settlements, guilds, trade, travel, and dungeons.
- **Persistence layer:** accounts, characters, inventories, world state, event history, economy ledgers, and audit records.
- **Operations layer:** metrics, logs, alerts, backups, deployment, rollback, and recovery.

These are logical responsibilities. Early prototypes may run several responsibilities in one process; they should remain separable in code and data contracts.

## 4. Active and background simulation

### Active simulation
Use detailed, frequent simulation where players are nearby or an event requires immediate interaction:
- movement and combat;
- perception and local NPC decisions;
- nearby conversations and interactions;
- tactical encounters and short-lived effects.

### Background simulation
When an area is unoccupied, avoid simulating every frame or every movement. Advance meaningful state through scheduled ticks, elapsed-time calculations, and event processing:
- work shifts, production, consumption, trade and stock;
- travel, migration and settlement changes;
- organisation plans and regional events;
- NPC memories and rumours only when a plausible information event occurs;
- dungeon mana accumulation, instability, population and containment;
- consequences of unresolved events.

On reactivation, calculate elapsed-time consequences from recorded state, rates, event timestamps, resource limits, and causal rules. Do not simply invent a random result for the elapsed period.

### Consistency requirements
- Store authoritative timestamps and event identifiers.
- Use deterministic or reproducible calculations where practical.
- Make event processing idempotent so retries do not duplicate rewards, production, deaths, or currency.
- Bound catch-up work; process long offline intervals in batches.
- Preserve causal history and provenance for important world changes.
- Do not allow NPCs to know information without a plausible observation, record, witness, or communication path.

## 5. World partitioning and scaling

The world is conceptually one world. It may be hosted by multiple processes or machines:
- regional simulation workers;
- player-facing zone/area servers;
- separate dungeon or encounter instances when appropriate;
- shared account, persistence, economy, and world-event services.

Region boundaries are an implementation detail, not separate lore worlds. Define hand-off and ownership rules so a player can travel between regions without duplicating character state. Avoid premature microservices: begin with a modular prototype and split services when measurements justify it.

## 6. Cloud hosting direction

Google Cloud Compute Engine is a candidate for persistent virtual machines. Kubernetes may later orchestrate containerised services, and Agones may be evaluated for lifecycle management of dedicated game-server processes. These are candidate technologies, not locked vendor choices.

Do not deploy a complex Kubernetes cluster before the prototype needs it. First prove the game server and persistence model with a small test deployment. Compare total cost, operational complexity, network latency, regional availability, backup options, and migration effort before selecting production hosting.

Cloud resources, bandwidth, storage, backups, monitoring, and operational support incur costs. Use budget alerts, quotas, least-privilege access, and shutdown schedules for non-production resources where safe. Never store provider credentials in the repository or client builds.

## 7. Reliability and security requirements

- Server-side validation for movement, combat, inventory, currency, progression, trading, and purchases.
- Authentication, session expiry, rate limiting, and abuse protection.
- Durable writes and transaction boundaries for valuable state.
- Idempotent event and payment processing.
- Automated backups with tested restoration.
- Health checks, monitoring, alerting, structured logs, and deployment rollback.
- Separate development, staging, and production environments.
- Secrets manager/environment injection; no credentials committed to Git.
- Admin actions require authentication, least privilege, and tamper-evident audit logs.
- Load testing and failure testing before raising population targets.

## 8. Development stages

1. Local single-process simulation and persistence tests.
2. Small remote authoritative server with a handful of test clients.
3. Reconnection, save/load, and background-time advancement.
4. One region with active/background simulation and a small NPC population.
5. Multiple region processes with controlled player hand-off.
6. Load, latency, recovery, security, and cost tests.
7. Production architecture and provider selection after evidence from prototypes.

## 9. Acceptance criteria

- The world state advances while all test clients are disconnected.
- Reconnecting clients receive the correct persisted state.
- Background catch-up does not duplicate or lose economic events.
- NPC knowledge remains bounded by plausible sources.
- Server restart and recovery preserve authoritative character and world state.
- A client cannot authoritatively grant itself currency, items, levels, or combat outcomes.
- Region hand-off does not duplicate or lose a character.
- Monitoring exposes resource use, simulation backlog, errors, and network health.
- Costs and capacity are measured before any public population promise.

## 10. Explicitly undecided

Cloud provider, deployment region, engine, transport protocol, database products, shard/zone topology, player capacity, instance sizes, availability targets, and production budget remain undecided until research and prototypes are complete.
