# TAYGAN MMORPG — Project Context

**Project status:** concept and pre-production planning.  
**Project name:** TAYGAN.  
**Target platforms:** one shared game for mobile and PC.  
**Project owner / intended in-game administrator name:** TAYGAN.

## 1. Core vision
Create a large medieval-fantasy anime-inspired action MMORPG with a third-person camera, real-time combat, multiple playable races, class specializations, exploration, dungeons/raids, crafting, trade, settlements, secrets, and a persistent shared world.

The intended experience combines:
- accessible action combat;
- meaningful character development through talent choices;
- exploration and hidden discoveries;
- a living economy with player professions;
- cooperative group content;
- a world with layered history, rumours, and mysteries;
- autonomous social and faction responses to player discoveries and decisions.

## 2. Confirmed concept decisions
- A single game concept is intended to support both mobile and PC, rather than separate unrelated games.
- Visual direction: medieval fantasy with anime influence.
- Camera: third-person.
- Combat: real-time action.
- Playable peoples discussed: humans, elves, dwarves, orcs, and potentially additional races.
- Roles discussed: mages, swordsmen, tanks, archers, and other archetypes.
- Enemies include goblins, demons, and bosses.
- Group size discussed: approximately 10–15 players depending on activity, location, and difficulty. This is a design target, not a tested technical limit.
- The world should contain a central city, many settlements, and the possibility of player-developed or player-owned cities. Around five such cities were initially discussed, but the final count is not fixed.
- A region called the Union of Tribes is reached through a gate/teleport with a fee.
- Crafting and economy include professions such as blacksmithing and merchant/trading.
- Some mechanisms and secrets are activated through player actions rather than obvious instructions.
- Character talent choices influence class evolution. Example: a swordsman who emphasizes defense may evolve toward a heavy knight.
- Cosmetic customization should include race-specific options, such as elf eyes and ears.
- Talent reset was originally intended to require administrator permission; this rule needs review for fairness and player experience before implementation.
- Hidden quests may exist in starting villages.
- A secret faction called **Order of the Black Veil** exists only in selected cities, has a base, and may invite some players.
- A further shadow organisation referred to by the owner as **Black Raven / Чёрный Ворон** may respond to publicised discoveries by attempting recruitment or initiating a persistent pursuit storyline. Its exact identity and relationship to the Order of the Black Veil are not yet decided; do not merge the names without approval.
- Public disclosure of a hidden discovery can spread through NPC and player social networks. If the information plausibly reaches the shadow organisation, it may take interest in the discoverer and other informed witnesses.
- Shadow-faction storylines may branch into recruitment or pursuit, with staged escalation, player counterplay, and consequences for the wider group.
- NPC rumours are incomplete and may be delayed or distorted. They prompt investigation, not automatic certainty. NPCs check available evidence and records before important decisions.
- Guilds may review repeated low-tier paid contracts when a party has outgrown them and the conduct conflicts with communicated guild rules. Warnings precede proportionate penalties; simply entering an easy dungeon is not automatically misconduct.
- Official guild assignments use rank and demonstrated capability requirements. An A-rank character/party ordinarily cannot receive an S-rank contract when capability is insufficient. Exceptional review may consider verified hidden abilities or legendary talent paths without automatically changing the character's formal rank.
- Guild registration may include acknowledgement of the charter, conduct rules, contract/reward terms, and general risks. A separate assignment-specific risk agreement may be required for exceptional high-risk permission; general registration is not blanket consent to every future hazard.
- NPC personalities, goals, loyalties, relationships, and principles influence how they interpret rumours and exercise discretion, while documented rules and evidence remain relevant.
- The world is intended to simulate autonomous NPC lives and causal events across personal, household, community, economic, political, cultural, and regional domains. NPCs may continue resolving events without player involvement.
- The economy is interconnected: gathering, farming, crafting, alchemy, healing services, trade, transport, households, guilds, and governments influence one another.
- Alchemy includes collaborative research of remedies for fictional treatable illnesses, followed by production and sale through player/NPC markets. This is a gameplay and economic chain, not just a vendor menu.

### 2.1 Approved NPC psychology and knowledge rules
- Every NPC, including ordinary residents and rulers, has an individual history, personal knowledge, motives, relationships, and ongoing activities. Family/household relationships are represented where appropriate.
- NPCs have individual goals and intentions; no two NPCs are required to react identically to the same event.
- NPC emotional reactions depend on personality, interpretation, current circumstances, and personal stakes.
- Relationships use separate dimensions such as trust, respect, liking, gratitude, fear, suspicion, and resentment; they are not collapsed into one friendship score.
- Trust and personal regard are earned through consistent, meaningful behaviour, keeping promises, and fulfilling relevant obligations. Full trust is not granted by a single generic interaction.
- An NPC with harmful or selfish motives may still trust or favour a player; trust does not imply goodness or shared values.
- NPCs can learn through observation and practice, and have habits and routines that adapt to disruptions.
- NPCs only know what they have perceived, experienced, remembered, or received through plausible information channels by the current simulation time. They cannot read hidden server state or know future events.
- NPC personality traits are comparatively stable; mood and immediate opinions can change faster, while trust, habits, and deep values change through accumulated experience.
- NPCs can make mistakes, misunderstand information, forget details, and hold inaccurate beliefs.
- All NPCs have individual identity; computational detail may vary with relevance and distance without removing their agency or causal continuity.
- See [DESIGN/NPC_PSYCHOLOGY_AND_HUMAN_BEHAVIOR.md](DESIGN/NPC_PSYCHOLOGY_AND_HUMAN_BEHAVIOR.md) for the approved design foundation and prototype architecture.

## 3. Health-event boundaries
- Kings, queens, and ordinary residents may experience fictional, non-graphic, treatable illnesses.
- Appropriate remedies may be researched and crafted through alchemy, potentially with collaboration between players and NPC specialists.
- The project excludes disability systems, permanent impairment, and comparable conditions as gameplay or narrative mechanics.
- Health events should focus on treatment, research, ingredient supply, cooperation, and social/economic consequences. Avoid graphic descriptions.
- Do not assume every condition has one universal instant cure; different fictional conditions may require distinct research and remedies.

## 4. Development constraints and working preferences
- The project owner is a beginner programmer and prefers clear, complete, step-by-step deliverables.
- Prefer free or free-tier tools where practical; clearly state quotas, limitations, and costs.
- The owner's laptop is low-spec: Acer Aspire 325-45 (as described by the owner), Intel Celeron N4500, 8 GB RAM, Windows 11. Avoid assuming that heavy local builds, large local models, or high-end editor workflows will run smoothly.
- The owner often works with AI on an Android phone and transfers code/files to a laptop manually.
- Prioritize small, testable milestones and cloud/remote workflows when appropriate.
- Do not promise that a full MMORPG can be produced quickly or without substantial engineering, hosting, testing, and ongoing costs.

## 5. Not yet decided — do not invent answers
The following require research, prototypes, and owner approval:
- game engine and rendering pipeline;
- networking model, server authority, hosting provider, and operational cost;
- exact target devices and minimum specifications;
- combat feel, movement, targeting, cooldowns, and input scheme;
- final list of races, classes, skills, and progression rates;
- world map scale, regions, travel rules, and exact number of player cities;
- PvE/PvP rules, death/defeat consequences, loot, and anti-griefing;
- exact guild warning thresholds, fine amounts, contract eligibility formulas, and appeal/review procedures;
- exact rank thresholds and capability evaluation formula;
- exact registration and risk-agreement wording and any loss-compensation rules;
- whether Black Raven and the Order of the Black Veil are the same, allied, rival, or otherwise connected;
- exact faction escalation pacing, recruitment criteria, and story resolution rules;
- economy design details, currency, trading restrictions, and anti-bot measures;
- monetization (if any);
- accessibility, localization, and moderation;
- data privacy, account security, backups, anti-cheat, and admin audit logs;
- final NPC trait weights, emotional equations, memory capacity/forgetting rules, and action utility formulas;
- full NPC family-generation rules and the exact depth of simulation for each population tier.

## 6. Design principles
1. Build a small playable vertical slice before attempting a huge world.
2. Mobile and PC must share a coherent design, while input/UI can adapt to each platform.
3. Server authority should be considered for important multiplayer state, economy, and progression.
4. Avoid pay-to-win design unless explicitly approved after careful evaluation.
5. Secrets should reward exploration without making essential content unfairly obscure.
6. Admin power must be protected by authentication, logging, and safeguards.
7. Performance and network requirements must be measured on representative low-end devices.
8. Every major system should have a documented purpose, risks, and test plan.
9. Simulate events through plausible causes, actors, information sources, resources, and consequences; do not make the player the centre of every event.
10. Keep NPC knowledge, personal trust, public reputation, and faction standing distinct.
11. Treat rumours as uncertain information, not proof; record plausible sources and verify important claims.
12. Make guild permissions and penalties traceable to published rules, demonstrated capability, and documented decisions.
13. Let hidden discoveries create persistent, branching consequences without making every secret trigger the same faction response.
14. NPC decision-making must use only the observations and knowledge supplied to that NPC; never expose omniscient world state or future events to its reasoning layer.
15. Separate authoritative simulation from visual presentation. PC and mobile graphics may differ in fidelity, but gameplay rules, NPC decisions, and player capabilities must remain equivalent.

## 7. Current first milestone
Research and recommend a feasible engine + networking architecture for a beginner-led, low-budget, cross-platform MMORPG prototype. Then define a minimal vertical slice:
- one small test area;
- one playable character;
- third-person camera and basic movement;
- one basic combat loop;
- one enemy type;
- simple health/UI;
- local test first, then a small multiplayer proof of concept;
- profiling on modest hardware.

No engine or architecture is approved in this document yet. Present options with trade-offs and wait for owner approval before locking the choice.

## 8. Living-world design references
- See [DESIGN/LIVING_WORLD_AND_ECONOMY.md](DESIGN/LIVING_WORLD_AND_ECONOMY.md) for the event catalogue, NPC simulation rules, alchemy research and production chain, market interactions, health-event exclusions, implementation stages, and acceptance criteria.
- See [DESIGN/SOCIAL_INTELLIGENCE_GUILD_ACCESS_AND_SHADOW_FACTIONS.md](DESIGN/SOCIAL_INTELLIGENCE_GUILD_ACCESS_AND_SHADOW_FACTIONS.md) for rumours, guild oversight, ranked assignment permissions, risk agreements, hidden discoveries, and branching Black Raven story arcs.
- See [DESIGN/NPC_PSYCHOLOGY_AND_HUMAN_BEHAVIOR.md](DESIGN/NPC_PSYCHOLOGY_AND_HUMAN_BEHAVIOR.md) for individual NPC psychology, relationships, bounded knowledge, social learning, routines, and the first code foundation.


## 8. Additional approved design foundations (2026-12-24)

- **Progression and opportunity:** wealth may accelerate preparation and access to ordinary services, but it is not the sole route to high potential. Exploration, hidden conditions, knowledge, mastery, NPC relationships, and difficult trials provide meaningful alternative routes to valuable and legendary rewards. This is not forced equality: paths may differ in speed, cost, risk, and playstyle.
- **Legendary rewards:** legendary specialisations/classes, equipment, knowledge, titles, and exceptional masks are earned through play, not real-money purchases. They should create distinctive options rather than automatically invalidate all ordinary equipment.
- **Earned mask mysteries:** a small number of special masks may require a distributed clue trail, preservation and comparison of partial information, location inference, an unusual entrance condition, and a themed final trial. Masks are non-paid and should not provide direct combat superiority.
- **Cosmetic equipment appearance:** plan one appearance/skin framework for supported weapons and equipment, shared by players and NPCs. Players should be able to inspect, rotate, zoom, and preview relevant first-/third-person views where supported. Other players see applied cosmetics. Skins never alter combat or competitive values. Inventory, equipment, appearance, and shop panels are planned; exact controls remain configurable and remappable.
- **NPC visual identity:** NPC clothing, armour and weapon appearance can communicate occupation, region, organisation, personal history, status, and taste. Appearance is not a deterministic indicator of actual ability.
- **Social prejudice and merit:** fictional NPCs and societies may express prejudice based on race, origin, wealth, class, or reputation, but this does not set a character's maximum potential. Player actions, learning, skill, service, discoveries, and reliability can change individual opinions and, over time, institutional attitudes. Reactions remain varied and source-dependent.
- **Special merchants:** the real-money catalogue may include only a limited set of ordinary non-rare crafting/production materials in addition to cosmetics. All important materials remain obtainable without payment; no rare, legendary, progression-gating, or combat-advantage materials are sold. Discounts may reflect sustained trust earned through conduct and fulfilled agreements, never spending alone.
- **Deferred scope:** detailed race/culture design for orcs and other peoples is deliberately postponed until the core design and technical foundation are more complete.

See `DESIGN/PROGRESSION_ECONOMY_AND_LEGENDARY_REWARDS.md`, `DESIGN/EXPLORATION_LEGACY_MASKS.md`, and `DESIGN/APPEARANCE_AND_EQUIPMENT_SKINS.md`.


## 9. Persistent server and world geography foundations (approved direction, 2026-12-24)

- TAYGAN is intended as one persistent shared world for PC and mobile, targeting 24/7 operation even when individual players or all players are offline.
- The world must not depend on the owner's personal computer being online.
- Active simulation is detailed near players and during immediate encounters. Background simulation advances meaningful state through scheduled events, elapsed-time calculations, and causal rules rather than simulating every entity every frame.
- Background systems include NPC work and social events, households, production/consumption, trade, travel, migration, organisations, regional events, and dungeon state.
- On player return, the server calculates elapsed-time consequences from persisted timestamps, rates, resource constraints, and intervening events. Important changes retain causal history and provenance; processing must be idempotent.
- The conceptual world is one shared world, but implementation may use multiple region/area processes, dungeon instances, and shared persistence services. Region boundaries must not create disconnected lore worlds or duplicate character state.
- Server authority is required for valuable multiplayer state, including accounts, progression, inventory, currency, combat outcomes, and purchases.
- Google Cloud Compute Engine is a candidate for persistent virtual machines; Kubernetes and Agones are candidates for later orchestration. No cloud provider or production topology is locked yet. Start with a small test deployment, budget controls, and measured load tests; cloud operation has ongoing costs.
- Provider portability, monitoring, backups, restoration tests, access control, secrets management, audit logs, and recovery are architectural requirements.
- World geography should have distinct connected regions shaped by terrain, climate, ecology, history, culture, resources, architecture, and trade. Proposed macro-regions include central lands, ancient forests, mountain territories, steppes/river valleys, borderlands, and demon territories; exact map, borders, scale, and assignments remain undecided.
- Dungeons are persistent locations with an origin, history, ecology, inhabitants, resources, and state. Possible origins include natural caverns, abandoned settlements/temples/fortresses, ancient magical structures, demonic influence, occultist activity, mana deposits, and past magical disasters.
- Dungeon danger is not determined by proximity to demon lands alone. Track source intensity, mana saturation, containment integrity, corruption/influence, ecological pressure, and regional exposure as distinct variables.
- Mana-stone saturation or failed containment can gradually destabilise a dungeon. Possible outcomes include changed magical conditions, creature activity/migration, newly accessible areas, warning signs, regional effects, and a breach that allows threats to escape.
- Dungeon state bands are conceptual: dormant/low activity, active, unstable, critical, breach. Not every dungeon must reach every band.
- Breaches are persistent world events. NPCs, guilds, governments, and organisations may respond according to their knowledge, capabilities, resources, distance, and motives. Players are not the only possible responders or resolution path.
- Exact world map, dungeon taxonomy, mana equations, thresholds, creature ecology, breach frequency, and cloud provider remain open pending prototype and owner review.
- See `DESIGN/SERVER_INFRASTRUCTURE_AND_PERSISTENT_WORLD.md` and `DESIGN/WORLD_GEOGRAPHY_AND_DUNGEON_INSTABILITY.md`.
