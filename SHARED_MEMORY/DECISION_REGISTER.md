# TAYGAN — Decision Register

This is the canonical durable register of project decisions. The status labels are mandatory and must not be silently changed.

## 1. Status taxonomy

| Status | Meaning |
|---|---|
| **Approved** | Owner-approved decision; preserve unless the owner changes it. |
| **Candidate** | Promising proposal awaiting validation; not final. |
| **Experimental** | Mechanic or implementation being tested; not mandatory. |
| **Target** | Measurement goal, not a guarantee. |
| **Research** | Requires separate investigation; support is not confirmed. |

Only the project owner can approve or revoke major decisions. Every status change must include reason and date.

## 2. Technical and architecture decisions

| Topic | Decision | Status | Limits |
|---|---|---|---|
| Engine | Godot 4 | Approved | First prototype baseline. |
| Renderer | Compatibility Renderer | Approved | OpenGL ES 3.0 Android / OpenGL 3.3 desktop baseline. |
| Primary language | GDScript | Approved | First prototype client/server logic. |
| C# | Possible optimization path | Research | Only after profiling; no guaranteed speed-up. |
| Low-end baseline | Acer Aspire A325-45, 720p/30 FPS | Target | Test target, not guarantee or final minimum spec. |
| Realtime transport | ENet | Candidate | Needs prototype and load testing. |
| Database | PostgreSQL | Candidate | First network prototype; local tests may run without DB. |
| Server authority | Important multiplayer state validated by server | Approved direction | Production security design still required. |
| Spatial filtering | Spatial Grid / Interest Management | Candidate | Requires profiling and network tests. |
| iOS | Export and device support | Research | Test actual Godot export templates and Apple devices. |
| Item identity | Server-generated item_instance_id UUID + UNIQUE constraint | Approved | Stackable items use quantities. |
| Idempotency | Atomic server-side key check, operation and persistence | Approved | In one transaction; durable scope required. |
| Data logs | Distinguish PostgreSQL WAL and application Audit Log | Approved | Redis is cache only, not sole permanent storage. |
| Duplicate UUID handling | Roll back disputed transaction; preserve original item; log incident | Approved | Quarantine only separately detected suspicious records after review; no automatic account lock. |
| Network load target | 50+ connected clients and 30–60 Hz experimental update range | Target | Requires load testing; not a capacity guarantee. |

## 3. Gameplay decisions

| Topic | Decision | Status | Limits |
|---|---|---|---|
| Combat | Third-person real-time Action Combat, Non-Target | Approved | Exact feel, timings and balance need prototyping. |
| Talent progression | Broad classless talent tree | Approved | No rigid starting class lock. |
| Vitality / Spirit | Vitality for HP/physical resilience; Spirit for mana/magic resilience/regen | Approved | Exact formulas remain to be balanced. |
| Balance analytics | DPS, EHP, HPS, CC, Mobility, Resource | Target | Profiling dimensions, not mandatory stats. |
| NPC society | Schedules, professions, social links, family ties, memory and relationships | Approved | Scope staged to meet performance budget. |
| Distant NPCs | Low-Tick / simplified simulation | Approved | Exact rates and populations are Targets to measure. |
| Dungeon pacing | Clear → rest → micro-challenge → boss | Approved | Rewards and difficulty need testing. |
| Solo rewards | No guaranteed better legendary chance for solo players | Approved | Exact loot system remains open. |
| Emergent world | Player settlements, caravans, factions, Creator mystery and secrets | Approved concept | Detailed governance and mechanics remain open. |
| Two-handed weapon in one hand at 150+ Strength | High-Strength equipment mechanic | Experimental | Balance, animation and usability test required. |

## 4. Races, cultures and mentors

| Topic | Decision | Status | Limits |
|---|---|---|---|
| Starting regions | Each playable race has its own starting settlement or starting region | Approved | Number, geography, names, distribution and travel rules open. |
| Cultural learning | Cultural advantages without hard locks on other cultures' skills | Approved | No final numeric racial bonuses or exclusive skills approved. |
| NPC mentor training | Practical tasks and trials for learning | Candidate | Prototype access check exists; full skill unlock system does not. |
| Hidden quest ranks | F–S rank idea | Candidate | Scale, rewards and access conditions not finalized. |

## 5. NPC information and social systems

| Topic | Decision | Status | Limits |
|---|---|---|---|
| Information spread | Rumors travel through social connections, not global instant knowledge | Approved | Organization channels need separate modeling. |
| Individual knowledge | Each NPC has own knowledge and source history | Approved | Multiple versions may coexist. |
| Detail distortion | Retellings may lose or distort details; not every retelling must distort | Approved | Prototype currently reduces precision but retains literal values. |
| Rumor vs evidence | Rumor alone does not prove a specific crime | Approved | Evidence provenance and investigation are separate. |
| Rumor prototype | RumorRecord, per-NPC knowledge and social transmission | Candidate | In-memory prototype; no production persistence/networking. |
| Fame / reputation / wanted / bounty | Keep these separate; wanted and bounty are organization-specific | Candidate | Calculation and organization intelligence not implemented. |
| Personal trust | Not inherited through acquaintances; each NPC decides independently | Candidate design principle | Requires explicit relationship model and integration. |
| Hidden biographies/secrets | Discover through context/actions, not automatic UI disclosure | Candidate | Individual conditions and persistence need design. |
| NPC organization loyalties/corruption/counterplay | NPC may help or oppose depending on motives, resources and affiliations | Candidate | Association is not proof of a specific crime; capabilities must be bounded. |
| Autonomous world events | World develops independently and in response to player actions | Candidate design | Event frequency, uniqueness and persistence need design. |

## 6. Trust and evidence prototypes

| Topic | Status | Notes |
|---|---|---|
| Trust Core | Candidate prototype | In-memory per subject-target pair; rank thresholds are prototype values. |
| Evidence Registry | Candidate prototype | In-memory provenance records; no persistent audit history. |
| Evidence reliability coefficients | Candidate | Not truth probabilities or approved balance. |
| Hybrid evidence validation | Candidate | Authenticated physical items/official documents may validate directly; indirect evidence requires one additional distinct source group beyond the target source group. |
| Contradictions | Candidate | Same claim key/scope with different values blocks automatic verification; validator does not select a winner. |
| Investigation workflow | Candidate / not yet implemented | Must separate event established from culprit proven. |
| Investigation outcomes | Candidate | INCONCLUSIVE, CONFLICTED, RESOLVED_GUILTY, FAILED; FAILED only for proven intentional fabrication/knowing false accusation. |
| Trust consequences | Candidate | Apply once after authoritative verdict; honest error or insufficient evidence should not trigger malicious-fabrication penalty. |

## 7. Additional world and content systems

| Topic | Decision | Status | Limits |
|---|---|---|---|
| World exploration and randomization | Exploration is a core world pillar; randomized/discovered content is part of the direction | Approved | Exact generation rules, map persistence and seed model remain open. |
| Dragons and Dragonites | Dragon-related creatures/ecology | Candidate | Species, behavior, habitats and role in lore require design. |
| Dragon habitats | High-altitude zones, nesting areas and eggs | Candidate | Spawn ecology, breeding and interactions are not finalized. |
| Mountain route barriers | Powerful creatures may naturally discourage beginner access to dangerous high-altitude routes | Candidate | Must not become an arbitrary invisible wall or unfair progression lock. |
| Mutating Cultist Dungeons | Cultist activity may alter dungeon monsters | Candidate | Frequency, counterplay and consequences require testing. |
| Mana Stones | Cultist cells may use Mana Stones to mutate/evolve monsters | Candidate | Exact magic rules and balance remain open. |
| Item rarity tiers | Common, Uncommon, Rare, Epic, Legendary, Mythic | Candidate | Preliminary taxonomy only; drop rates, power and progression not approved. |
| Shadow markets / informants | Hidden NPC networks and faction-linked markets | Candidate | Access, trust, evidence and organization rules need design. |
| Player moral paths | Player actions may lead communities to see them as protector or destroyer | Candidate | Avoid a single universal morality meter; reputation remains context-specific. |

## 8. Prototype implementation status

- RegionState / WorldSimulation: local in-memory scaffold; event formulas Experimental.
- MentorTrainingService: data-driven access check; does not grant skills or persist progress.
- TrustService: in-memory only; operation idempotency is not durable.
- EvidenceRegistry: in-memory only; server authority and persistent uniqueness are future work.
- EvidenceValidator: local prototype; source/item registries are trusted inputs; public GDScript methods are not production security.
- RumorPropagationService: in-memory only; social graph is explicitly registered; detail precision decays deterministically while literal details remain unchanged.
- No production backend, MMO networking, durable world persistence or complete game is implemented.

## 9. Validation and governance rules

1. Candidate is not final.
2. Experimental is not mandatory.
3. Target is not a guarantee.
4. Research is not confirmed support.
5. Do not claim tests passed until executed and recorded.
6. Keep the owner as final authority for major decisions.
7. If documents conflict, identify the conflict rather than guessing.
8. Never commit secrets to this public repository.
