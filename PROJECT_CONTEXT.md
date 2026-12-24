# TAYGAN MMORPG — Project Context

**Project status:** pre-production + early local prototype scaffolds. The project is not a production-ready MMORPG.
**Canonical repository:** https://github.com/kyrgyztaygan-glitch/code
**Project owner / intended in-game administrator identity:** TAYGAN.
**Target platforms:** one shared game for PC and Android. iOS remains Research.

## 1. Core vision

TAYGAN is a medieval-fantasy, anime-inspired, third-person, real-time Action MMORPG with a persistent world, multiple playable peoples, flexible character development, exploration, dungeons, crafting, trade, settlements, factions and a society of NPCs.

The world should exist independently of the player. NPCs and organizations have their own goals, routines, relationships and resources. Events can happen without the player, while player actions can also change the world. The player is a participant in the world, not its center.

## 2. Confirmed concept decisions

- One shared game ecosystem is intended for PC and Android.
- Visual direction: medieval fantasy with anime influence; third-person camera.
- Combat direction: real-time Action Combat, Non-Target.
- Playable peoples discussed: humans, elves, dwarves, orcs and potentially others.
- Each playable race has its own starting settlement or starting region (**Approved**). Exact count, geography, names, population distribution and cross-region travel remain open.
- Cultural origin may provide distinctive learning opportunities, traditions, context or early advantages, but must not lock a player out of other cultures' skills (**Approved**).
- Character progression uses a broad, classless talent tree; players can combine branches and develop hybrid roles (**Approved**).
- Roles such as swordsman, tank, mage and archer are archetypes, not mandatory starting classes.
- Group size around 10–15 is a design target for suitable activities, not a tested server limit.
- The world concept includes a central city, many settlements and player-developed/player-owned cities; the initially discussed count of about five is not final.
- The Union of Tribes is reached through a paid gate/teleport; details remain to be designed.
- Crafting and economy include professions such as blacksmithing and merchant/trading.
- Hidden mechanisms and quests may depend on player actions and exploration.
- The Order of the Black Veil is a secret faction present only in selected cities, with a base and possible invitations.
- Lore includes an ancient Creator, whose history is remembered differently by different peoples. One account says the Creator helped the first king and then disappeared; conflicting accounts are intentional.
- NPCs are intended to be inhabitants with individual identities, histories, routines, relationships, loyalties, knowledge and goals.
- NPC knowledge is individual and spreads through social connections; information does not become globally known at once (**Approved**).
- Rumors may lose or distort details across retellings, but distortion is not mandatory on every transmission (**Approved**).
- Rumor is not proof of a specific crime; evidence provenance and investigation are separate systems (**Approved**).
- NPC trust, community reputation, faction standing, fame/awareness, wanted status and bounty must remain distinct concepts.
- The intended in-game administrator identity is TAYGAN. Exact permissions, authentication, safeguards and audit rules remain to be designed.

## 3. Current technical decisions and statuses

- **Godot 4 — Approved** for the prototype.
- **GDScript — Approved** as the primary language for the first prototype.
- **Compatibility Renderer — Approved** as the baseline for the first local prototype. OpenGL ES 3.0 on Android and OpenGL 3.3 on desktop.
- **C# — Research** as a possible optimization option only after profiling; no speed-up is guaranteed.
- **ENet — Candidate** for real-time gameplay networking.
- **PostgreSQL — Candidate** for the first networked prototype; local offline mechanics tests can run without a database.
- Server-authoritative architecture is the intended direction for important multiplayer state, combat outcomes, inventory, currency and progression.
- Spatial Grid / Interest Management is the intended direction for filtering nearby entity updates.
- Far NPCs should use Low-Tick or aggregate simulation; nearby significant NPCs can use fuller simulation.
- iOS export and graphics API compatibility remain Research and require actual device/export testing.
- Acer Aspire A325-45, Intel Celeron N4500, 8 GB RAM and integrated Intel UHD graphics are the low-end development baseline. 720p/30 FPS is a **Target for measurement**, not a guarantee or final minimum specification.

### Data integrity principles

- Unique individual item instances use server-generated \`item_instance_id\` UUIDs and a database UNIQUE constraint.
- Stackable consumables are represented by quantities rather than a separate UUID per unit.
- PostgreSQL WAL is the database durability log; application Audit Log is the business-action record; idempotency keys prevent duplicate processing. These are separate responsibilities.
- Critical operation idempotency must be checked, executed and persisted atomically.
- A duplicate UUID conflict rejects/rolls back only the disputed transaction; the original legitimate item remains untouched. Quarantine is only for a separately identified suspicious record after review.
- Redis, if used, is a cache and not the sole permanent inventory store.

## 4. Approved status taxonomy

All durable project decisions use these statuses:

- **Approved** — owner-approved decision; preserve unless the owner changes it.
- **Candidate** — promising proposal awaiting validation; not final.
- **Experimental** — mechanic or implementation being tested; not mandatory.
- **Target** — measurement goal, not a guarantee.
- **Research** — requires separate investigation; support is not confirmed.

Only the project owner can approve or revoke major decisions. Every status change must record a reason and date.

## 5. Prototype work already represented in this repository

The migrated project scaffolds include:
- region state and local world-event simulation;
- data-driven NPC mentor access checks;
- in-memory Trust Core;
- Evidence Registry and EvidenceValidator;
- rumor records, per-NPC knowledge profiles and social-connection propagation;
- JSON configuration and headless test scripts for these modules.

These are early prototypes, not production services. Persistence, networking, security boundaries, full integration and actual Godot execution remain incomplete. Test status is recorded in \`docs/testing/verification-status.md\`; do not claim tests passed until they have been run.

## 6. Important open design areas

- Full race list, world geography, region count and travel rules.
- Detailed combat feel, movement, input, hit detection, stamina/resource rules and PvP.
- Talent-tree content, progression rates, evolutions and reset policy.
- City ownership, governance, taxation, conflict and abuse prevention.
- Economy simulation, resource generation, prices, sinks, trading and bot resistance.
- Investigation case workflow and verdict rules.
- NPC personality, biography, secrets, faction loyalties, corruption and counterplay.
- Dragon/Dragonite ecology, mutating cultist dungeons, Mana Stones, shadow markets, informants and item-rarity progression (see DESIGN/WORLD_EXPLORATION_AND_CREATURES.md; status varies by concept).
- Organization-specific information networks, wanted status and bounty calculations.
- Production hosting, operations, security, privacy, moderation, backups and costs.

## 7. Development constraints and principles

1. Build a small playable vertical slice before attempting a huge world.
2. Keep mobile and PC coherent while adapting input and UI per platform.
3. Measure performance on representative devices; do not invent performance guarantees.
4. Prefer free/free-tier tools where practical and state quotas/costs clearly.
5. Use small, testable milestones and complete run instructions.
6. Keep client input separate from authoritative game state.
7. Do not add secrets, credentials, API keys, tokens or private personal data to this public repository.
8. Do not silently promote Candidate/Experimental/Target/Research items to Approved.
