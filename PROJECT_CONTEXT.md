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
- data privacy, account security, backups, anti-cheat, and admin audit logs.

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
