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

## 7. Secrets and faction systems
- Hidden mechanisms may activate through player actions.
- Starting villages may contain hidden quests.
- The **Order of the Black Veil** is a secret faction present only in selected cities. It has a base and may invite certain players.
- Invitation criteria, faction progression, rewards, and consequences are not yet designed.

Secrets should be discoverable and meaningful without blocking essential content behind arbitrary guesswork.

## 8. Character appearance
Support cosmetic customization, including race-specific features such as elf eyes and ears. Full customization scope and technical implementation are undecided.

## 9. Administrator role
The project owner intends to use the in-game identity TAYGAN and have broad administrator permissions.

Before implementation define:
- secure authentication and recovery;
- role-based permissions;
- audit logs for administrative actions;
- protections against accidental world/economy changes;
- separation between test and live environments.

Never put admin credentials or private keys in this public repository.

## 10. Living world and event-driven gameplay
NPCs should have individual personalities, occupations, routines, relationships, memories, goals, and information sources. They can cooperate, disagree, trade, investigate, conceal information, and act independently of the player.

Life events may involve households, work, education, public services, markets, guilds, politics, law, culture, travel, weather, regional security, and fictional treatable illnesses. Event outcomes should affect resources, prices, relationships, reputation, schedules, access, and future events.

**Health-event exclusion:** do not add disability systems, permanent impairment, or comparable gameplay/story mechanics. Illnesses used in events must be fictional, non-graphic, and treatable in-world.

See [LIVING_WORLD_AND_ECONOMY.md](LIVING_WORLD_AND_ECONOMY.md) for the full catalogue and implementation criteria.
