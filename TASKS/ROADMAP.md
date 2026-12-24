# TAYGAN Development Roadmap

The roadmap is a planning proposal, not a promise of delivery dates. Complete and validate each stage before expanding scope.

## Stage 0 — Project foundation
- [x] Record the core concept and constraints.
- [x] Establish a public shared documentation repository.
- [x] Agree on contribution and approval workflow.
- [x] Create a decision log for approved technical choices.

## Stage 1 — Technical feasibility research
- [ ] Compare suitable engines for mobile + PC.
- [ ] Compare networking approaches and authoritative server options.
- [ ] Estimate hosting, bandwidth, build, and maintenance costs.
- [ ] Identify free tiers and their limits.
- [ ] Check tool compatibility with the owner's low-spec laptop and phone-first workflow.
- [ ] Present a recommendation with trade-offs; obtain owner approval.

## Stage 2 — Vertical prototype
- [ ] One small test environment.
- [ ] One playable character and third-person camera.
- [ ] Basic movement and camera controls.
- [ ] One basic combat loop.
- [ ] One enemy with simple behavior.
- [ ] Health and minimal UI.
- [ ] Build and test on target mobile and PC devices.
- [ ] Measure frame rate, memory, load time, and input responsiveness.

## Stage 3 — RPG foundations
- [ ] Character data and progression.
- [ ] Stats and equipment.
- [ ] First class and talent branch.
- [ ] Save/load and account data design.
- [ ] Basic inventory.

## Stage 4 — Multiplayer proof of concept
- [ ] Small authoritative server prototype.
- [ ] Multiple players in one test area.
- [ ] Synchronize movement and combat state.
- [ ] Reconnection and basic persistence.
- [ ] Security and abuse review.
- [ ] Load test before increasing group sizes.

## Stage 5 — World systems and autonomous NPCs
- [ ] Central city and first settlement.
- [ ] First explorable region.
- [ ] Gate/teleport prototype for the Union of Tribes.
- [ ] Basic NPCs with schedules, occupations, relationships, memories, and information sources.
- [ ] Event lifecycle: trigger, awareness, NPC response, player opportunity, resolution, consequences, and memory.
- [ ] Prototype a household, community, or local trade event that can resolve without player involvement.
- [ ] Prototype a hidden interaction and one authored hidden location/discovery.
- [ ] Validate that NPCs do not know information without a plausible source.
- [ ] Prototype rumours with source, delay, confidence, distortion, and recipient-specific interpretation.
- [ ] Prototype an NPC manager reviewing a rumour against guild/player records.
- [ ] Prototype rank-based assignment eligibility and an evidence-based exceptional review.
- [ ] Represent guild charter acknowledgement and assignment-specific risk agreements.
- [ ] Prototype warning, rule breach, and proportionate guild penalty flow.
- [ ] Prototype personality-dependent but explainable NPC decisions.
- [x] Approve the universal NPC individuality and psychology design foundation.
- [x] Add initial Godot 4 scripts for NPC profiles, timestamped memory, relationship dimensions, and utility-based action selection.
- [ ] Integrate NPC scripts into a runnable Godot project and validate with in-engine tests.
- [ ] Add perception, schedule, family/household, social learning, and emotional appraisal modules.
- [ ] Add debug tools showing NPC knowledge sources, goals, relationship state, and decision reasoning.

## Stage 6 — Interconnected economy and professions
- [ ] First gathering/crafting profession.
- [ ] Blacksmithing prototype.
- [ ] Merchant/trading prototype with finite stock and local supply/demand.
- [ ] Alchemy ingredient-gathering and remedy-production chain.
- [ ] Collaborative research between players and/or NPC specialists.
- [ ] Remedy quality, recipe discovery, contracts, and market delivery.
- [ ] Prototype a fictional treatable illness event affecting residents or a ruler.
- [ ] Party and group activities.
- [ ] Economy balancing, anti-inflation, and anti-exploit review.

## Stage 7 — Regional and advanced world content
- [ ] Add seasonal and weather effects on gathering, travel, and markets.
- [ ] Add caravans, trade routes, and supply disruptions.
- [ ] Develop race histories and conflicting accounts.
- [ ] Design the Order of the Black Veil.
- [ ] Decide and document whether Black Raven is the same organisation, an alias, an ally, or a rival of the Order of the Black Veil.
- [ ] Add selected hidden quests, locations, mechanisms, and legendary-progression discoveries.
- [ ] Prototype public disclosure of a discovery spreading through social networks.
- [ ] Prototype Black Raven recruitment and staged pursuit branches, including party members who are informed witnesses.
- [ ] Add political, legal, cultural, and regional event chains.
- [ ] Design boss encounters and larger group content.
- [ ] Expand regions only after performance and server costs are understood.

## Stage 8 — Production readiness
- [ ] Account security and recovery.
- [ ] Backups and disaster recovery.
- [ ] Moderation and reporting.
- [ ] Anti-cheat and server validation.
- [ ] Privacy and legal review.
- [ ] Closed testing, bug triage, and release plan.

## Immediate next task
Integrate and test the NPC psychology foundation in a runnable Godot 4 project. Then add a small scenario with two contrasting NPCs, a delayed rumour, independent trust/respect values, and an event that interrupts a daily routine. Continue engine/network feasibility work before expanding to full MMORPG scope.


## Stage 9 — Progression fairness, discoveries, and appearance (design approved; implementation pending)
- [ ] Specify and prototype alternative progression routes: wealth/convenience versus exploration/mastery/knowledge.
- [ ] Define legendary specialisation unlock conditions and verify that they cannot be purchased.
- [ ] Prototype one multi-stage hidden discovery with distributed clues, source provenance, journal preservation, location inference, unusual entrance, and final trial.
- [ ] Create a small earned-mask collection with distinctive non-combat utility.
- [ ] Prototype a unified appearance data model for player and NPC equipment.
- [ ] Build a weapon/equipment preview with rotation/zoom and relevant first-/third-person views.
- [ ] Validate that cosmetic skins do not change gameplay values, hitboxes, visibility advantage, or combat performance.
- [ ] Prototype NPC visual identity variations by occupation, region, organisation, history, and personal taste.
- [ ] Prototype prejudice and evidence-based social change with varied NPC reactions and delayed information spread.
- [ ] Balance ordinary-material purchases and trust discounts; test for arbitrage, pay-to-win pressure, and market distortion.
- [ ] Defer detailed orc and other race/culture expansion until core design and technical foundations are stable.



## Stage 10 — Persistent world, server foundation, and dungeon ecology (design direction approved; implementation pending)
- [ ] Create a small local simulation that advances world state while no players are connected.
- [ ] Persist event timestamps, causal history, and state needed for offline catch-up.
- [ ] Implement idempotent background event processing and bounded catch-up batches.
- [ ] Prototype one region with active and background simulation modes.
- [ ] Prototype one dungeon with origin, mana source, saturation, containment, and state transitions.
- [ ] Prototype a breach as a regional event with NPC/guild/government responses.
- [ ] Validate that NPC knowledge and responses use plausible information and available resources.
- [ ] Compare Compute Engine, container deployment, Kubernetes, and Agones only against measured prototype needs.
- [ ] Deploy a small remote authoritative test server with budget alerts and no production credentials in source control.
- [ ] Test persistence, reconnect, restart recovery, monitoring, backups, and restoration.
- [ ] Load-test before setting player capacity or production availability promises.
- [ ] Keep cloud provider, region topology, database, engine, network protocol, and production budget open until research and prototypes support a decision.

## Immediate execution priority
Build the smallest end-to-end playable and persistent slice: one test region, one character, basic movement/interactions, one NPC, one dungeon, one mana/containment event, offline time advancement, save/load, and a small remote multiplayer proof of concept. Avoid expanding the world map or multiplying content before this loop is validated.
