# Gameplay Design — TAYGAN

This document records the current concept. Items marked **proposal** are not final decisions.

## 1. Genre and presentation
- Genre: medieval-fantasy action MMORPG.
- Visual direction: anime-inspired fantasy.
- Camera: third-person.
- Combat: real-time action.
- Platforms: mobile and PC in one shared game ecosystem.

## 2. Playable races
Confirmed as concepts under consideration:
- Humans
- Elves
- Dwarves
- Orcs
- Additional peoples may be designed later.

Race differences, racial abilities, starting regions, and balance are not yet specified. Avoid making a race strictly superior.

## 3. Roles and class evolution
Roles discussed:
- Swordsman / melee fighter
- Heavy knight / defensive specialization
- Mage
- Tank
- Archer
- Other archetypes to be designed

Progression should be influenced by talent-tree choices. Example: a swordsman who invests heavily in defensive talents may unlock a heavy-knight evolution. This is an example of the intended system, not a complete class tree.

Open design questions:
- Are classes selected at character creation or discovered through play?
- Can players combine weapon styles?
- How many talent branches exist?
- Are evolutions permanent, reversible, or resettable?
- How will balance be maintained across PvE and PvP?

The original concept restricts talent resets to administrator permission. Revisit this before implementation so ordinary players are not trapped by accidental choices.

## 4. Combat and encounters
- Combat should be real-time and action-oriented.
- Enemies discussed include goblins, demons, and bosses.
- Group content should support parties of roughly 10–15 players depending on activity and difficulty.

Not yet specified: targeting, stamina/mana, cooldowns, hit detection, crowd control, boss phases, aggro, downed states, PvP, loot distribution, and accessibility options.

## 5. World and travel
- A central city and multiple settlements form the world structure.
- Player-owned or player-developed cities are desired; about five were initially discussed, but the number is open.
- The Union of Tribes is a distinct region accessed through a gate/teleport and a fee.
- Exact map dimensions, travel times, transport network, and regional boundaries are undecided.

## 6. Professions and economy
Professions discussed include gathering, farming, blacksmithing, alchemy, healing services, and merchant/trading. Crafting, player trade, transport, and settlement services should contribute to one interconnected economy.

Alchemy is intended to be a collaborative research and production profession:
- players may work with other players or NPC specialists to research remedies for particular fictional treatable illnesses;
- gatherers and merchants supply ingredients and containers;
- alchemists refine formulas and produce remedies with different quality levels;
- healers, residents, institutions, and governments create demand;
- remedies can be sold or delivered through markets, shops, guild contracts, and direct trade.

A major event such as a king's or queen's illness can connect the court, healers, alchemists, gatherers, merchants, transport routes, and public reputation. NPCs may also work toward a resolution without player participation.

The detailed event catalogue, supply-chain rules, market behaviour, and health-event boundaries are documented in [LIVING_WORLD_AND_ECONOMY.md](LIVING_WORLD_AND_ECONOMY.md).

Open questions include resource sources, item durability, market fees, currency sinks, trade security, bot prevention, and whether crafted gear can be best-in-slot.

## 7. Secrets, hidden discoveries, and faction systems
- Hidden mechanisms may activate through player actions.
- Starting villages may contain hidden quests.
- The world may contain concealed places such as forgotten sanctuaries, sealed chambers, lost archives, abandoned settlements, and secret trial sites. This expands the existing hidden-quest and action-triggered-mechanism concept.
- Discoveries may reveal additional talent branches, special abilities, conditions for legendary-class opportunities, lost history, rare knowledge, or optional challenges.
- A secret faction called the **Order of the Black Veil** exists only in selected cities, has a base, and may invite some players.
- The owner has also referred to a shadow organisation called **Black Raven / Чёрный Ворон**. Its relationship to the Order of the Black Veil is intentionally unresolved pending a separate decision.
- If a player publicly shares a significant discovery, rumours may spread through plausible NPC/player networks. If the information reaches Black Raven, the organisation may attempt recruitment or begin a persistent pursuit storyline.
- A pursuit arc may escalate in stages. If the player disclosed the discovery to a party, the other informed members may also become witnesses and draw the organisation's attention. The group can make choices that change the arc.
- NPCs react according to their information sources, personality, goals, loyalties, and relationships. Rumours are incomplete information, not proof.

Secrets should be discoverable and meaningful without blocking essential content behind arbitrary guesswork. The detailed information flow, guild permissions, risk agreements, and shadow-faction story rules are documented in [SOCIAL_INTELLIGENCE_GUILD_ACCESS_AND_SHADOW_FACTIONS.md](SOCIAL_INTELLIGENCE_GUILD_ACCESS_AND_SHADOW_FACTIONS.md).

## 8. Guilds, rumours, and ranked assignment access
- Rumours may prompt a guild manager to review a player's or party's record, but the manager should verify relevant information before making an important decision.
- Guilds may regulate repeated low-tier paid contracts where a party has outgrown them and violates communicated guild rules. A warning precedes proportionate penalties. Simply entering an easy dungeon is not automatically a punishable offence.
- Official assignment access depends on the assignment's rank and demonstrated capability, not rank label alone. An A-rank character/party ordinarily cannot receive an S-rank contract when their actual capability is insufficient.
- A verified exceptional ability or hidden legendary progression may justify a special review or narrowly scoped permit without automatically changing formal rank.
- Guild registration may include acknowledgement of its charter, conduct rules, contract/reward terms, and general risks. A separate agreement may be required for an exceptional high-risk assignment. General registration is not blanket consent to every future hazard.
- NPC personality can affect discretion and interpretation, but decisions should remain explainable through evidence, rules, and the NPC's motivations.

## 9. Character appearance
Support cosmetic customization, including race-specific features such as elf eyes and ears. Full customization scope and technical implementation are undecided.

## 10. Administrator role
The project owner intends to use the in-game identity TAYGAN and have broad administrator permissions.

Before implementation define:
- secure authentication and recovery;
- role-based permissions;
- audit logs for administrative actions;
- protections against accidental world/economy changes;
- separation of test and live environments.

Never put admin credentials or private keys in this public repository.

## 11. Living world and event-driven gameplay
NPCs should have individual personalities, occupations, routines, relationships, memories, goals, and information sources. They can cooperate, disagree, trade, investigate, conceal information, and act independently of the player.

Life events may involve households, work, education, public services, markets, guilds, politics, law, culture, travel, weather, regional security, and fictional treatable illnesses. Event outcomes should affect resources, prices, relationships, reputation, schedules, access, and future events.

**Health-event exclusion:** do not add disability systems, permanent impairment, or comparable health-related gameplay/story mechanics. Illnesses used in events must be fictional, non-graphic, and treatable in-world.

See [LIVING_WORLD_AND_ECONOMY.md](LIVING_WORLD_AND_ECONOMY.md) for the full catalogue and implementation criteria.
