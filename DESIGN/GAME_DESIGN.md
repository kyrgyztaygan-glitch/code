# Gameplay Design — TAYGAN

This document records the high-level concept. Detailed mechanics and implementation status are maintained in the linked specifications. Items marked Candidate are not final decisions.

## 1. Genre and presentation
- Genre: medieval-fantasy action MMORPG.
- Visual direction: anime-inspired fantasy.
- Camera: third-person.
- Combat: real-time Action Combat, Non-Target.
- Platforms: one shared game ecosystem for mobile and PC.

## 2. Playable races and starting regions
Humans, elves, dwarves, orcs and potentially additional peoples are in the concept. **Approved:** each playable race has its own starting settlement or starting region. Exact race list, number and geography of settlements, population distribution and travel rules remain open.

**Approved:** cultural origin may provide traditions, context, mentor opportunities or early advantages, but does not permanently lock a player out of skills from other cultures.

## 3. Roles and progression
**Approved:** broad classless talent progression. Players develop hybrid roles through talent and skill combinations rather than selecting a rigid class at character creation.

Examples include swordsman, heavy knight, mage, tank and archer. These are archetypes, not mandatory starting classes. The original idea of admin-only talent reset requires further review before implementation.

Open design questions retained for future work:
- Which evolutions are discovered through play, and which are selected through talent investment?
- Can players combine weapon styles?
- How many talent branches are needed for the first playable build?
- Are evolutions permanent, reversible or resettable?
- How will balance be maintained across PvE and PvP?

Detailed progression and attribute direction: docs/gdd/systems.md.

## 4. Combat and encounters
Combat is real-time and action-oriented. Intended mechanics include dodge windows, shield blocking and timed parrying. Enemies discussed include goblins, demons and bosses. Group size around 10–15 players is a design target for suitable activities, not a tested server limit.

Open combat questions include targeting feel, movement, stamina/mana, cooldowns, hit detection, crowd control, boss phases, aggro, downed states, PvP, death consequences, loot distribution and accessibility options.

## 5. World and travel
A central city and multiple settlements form the world. Player-owned or player-developed cities are desired; about five were initially discussed, but the number is open. The Union of Tribes is a distinct region accessed through a paid gate/teleport. Exact map dimensions, travel times and regional boundaries are undecided.

## 6. Professions and economy
Professions discussed include blacksmithing and merchant/trading. Crafting, gathering, player trade and settlement services should contribute to a living economy. Resource sources, item durability, market fees, currency sinks, trade security, bot prevention and whether crafted gear can be best-in-slot remain open.

## 7. NPCs and living world
**Approved direction:** NPCs have schedules, professions, social connections, family ties, memory and relationships. Information spreads through social connections; individual NPCs may retain different versions of events. Rumor is not evidence.

Further NPC autonomy, hidden biographies, organizations, corruption, loyalties, counterplay and world events are documented in DESIGN/LIVING_WORLD_AND_NPC_AUTONOMY.md. Those additional mechanics remain Candidate unless explicitly marked Approved in the decision register.

## 8. Secrets and factions
The Order of the Black Veil is a secret faction present only in selected cities. It has a base and may invite certain players. Starting villages may contain hidden quests. Hidden mechanisms may activate through player actions.

Invitation criteria, faction progression, rewards, consequences and secret triggers require design. Secrets should reward exploration without making essential progression unfairly obscure. Preserve uncertainty around the ancient Creator until the owner approves definitive lore.

## 9. Character appearance
Support cosmetic customization, including race-specific features such as elf eyes and ears. Full scope and technical implementation are undecided.

## 10. Administrator role
The project owner intends to use the in-game identity TAYGAN and have broad administrator permissions. Before implementation define:
- secure authentication and recovery;
- role-based permissions;
- audit logs for administrative actions;
- protections against accidental world/economy changes;
- separation between test and live environments.

Never put admin credentials or private keys in this public repository.

## 11. Related specifications
- Detailed gameplay systems: docs/gdd/systems.md
- Living-world life cycle: docs/gdd/world-life-cycle.md
- NPC autonomy: DESIGN/LIVING_WORLD_AND_NPC_AUTONOMY.md
- Exploration and creatures: DESIGN/WORLD_EXPLORATION_AND_CREATURES.md
- Investigation and evidence: DESIGN/INVESTIGATION_SYSTEM.md and docs/evidence-validation.md
- World lore: LORE/WORLD_LORE.md
- Technical architecture: docs/tech/architecture.md
