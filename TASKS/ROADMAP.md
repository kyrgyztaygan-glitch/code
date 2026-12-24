# TAYGAN Development Roadmap

The roadmap is a planning proposal, not a promise of delivery dates. Complete and validate each stage before expanding scope.

## Stage 0 — Project foundation
- [x] Record the core concept and constraints.
- [x] Establish a public shared documentation repository.
- [ ] Agree on contribution and approval workflow.
- [ ] Create a decision log for approved technical choices.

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
- [ ] Prototype a hidden interaction.
- [ ] Validate that NPCs do not know information without a plausible source.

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
- [ ] Add selected hidden quests and mechanisms.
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
Produce a research report comparing realistic engine/network options and a small vertical-slice plan. Do not start a full MMORPG implementation before this feasibility work and owner approval.
