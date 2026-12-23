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
Professions discussed include blacksmithing and merchant/trading. Crafting, gathering, player trade, and settlement services should contribute to a living economy.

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
