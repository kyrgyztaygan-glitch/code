# TAYGAN — Systems & GDD Specification

## 1. Action Combat

**Approved direction:** third-person, real-time, Non-Target Action Combat.

Intended mechanics include dodge windows / i-frames, shield blocking with a resource cost and timed parrying. Exact timings, stamina costs, hit detection, animation rules, crowd control and PvP balance require prototyping.

## 2. Classless talent progression

**Approved:** characters are not locked into a rigid starting class. Players develop through a broad talent tree and can combine active/passive skills and attributes to form hybrid roles.

Examples such as a defensive swordsman evolving toward a heavy knight illustrate the intended flexibility; they are not a complete class tree.

Six balance metrics are used as analytics / profiling dimensions: DPS, EHP / survivability, HPS / healing, CC / crowd control, Mobility and Resource efficiency. These metrics are not mandatory stats or hard requirements for every build.

## 3. Attributes

**Approved:** Vitality and Spirit are separate:
- Vitality: HP, physical resistance and physical effective health.
- Spirit: mana, magic resistance and magical resource regeneration.

Other attribute functions and scaling remain subject to balance design.

**Experimental:** wielding a two-handed weapon in one hand at 150+ Strength. This is not an approved feature and requires animation, balance and usability testing.

## 4. NPC society

**Approved direction:** NPCs have schedules, professions, social connections, family ties, memory and relationships. They can pass information through social channels and react to the knowledge they actually possess.

Far NPCs use simplified Low-Tick simulation; nearby significant NPCs can use fuller behavior within the performance budget.

Detailed agency, secret biographies, organizations and counterplay are specified in DESIGN/LIVING_WORLD_AND_NPC_AUTONOMY.md and remain Candidate where not explicitly approved.

## 5. Settlements and player cities

The world concept includes a central city, settlements and player-developed/player-owned cities. Guilds or communities may contribute resources to settlement growth.

Governance, ownership, taxes, territory, sieges, protection against abuse and final city count remain open design work.

## 6. Races and cultural learning

**Approved:** each playable race has its own starting settlement or starting region. Cultural origin may provide context, traditions, mentor access or early advantages but cannot permanently lock players out of skills from other cultures.

Final races, racial abilities, settlement geography and balance remain open.

## 7. Lore, factions and secrets

The world includes the ancient Creator, the Order of the Black Veil, the Union of Tribes, hidden starting-village quests and secret mechanisms. Preserve uncertainty around lore until the owner approves definitive explanations.

Weather, time-of-day and moon-phase triggers are ideas requiring separate validation, not guaranteed global systems.

## 8. Dungeons, bosses and rewards

Proposed dungeon pacing:
1. Combat / clearing challenge.
2. Rest or regroup zone.
3. Micro-challenge.
4. Boss encounter.

Individual rewards (such as experience/currency) and group loot pools should be considered separately. Solo players are not guaranteed a better legendary drop chance. Exact reward math, difficulty scaling and loot rules remain to be balanced.

## 9. Caravans and economy

Caravans transport resources between regions and can be protected, delayed or attacked. Their outcomes may affect local availability and prices. Economy sinks such as repairs, market fees and service costs are candidates for controlling inflation.

No global automatic price swings or unlimited resource generation should be assumed. Economy formulas need simulation and abuse testing.
