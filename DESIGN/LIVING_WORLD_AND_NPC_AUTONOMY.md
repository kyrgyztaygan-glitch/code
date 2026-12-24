# TAYGAN — Living World and NPC Autonomy

**Design direction:** Candidate, unless a subsection is explicitly marked Approved.  
**Core principle:** the world exists not only for the player.

## 1. Design objective

NPCs should be inhabitants of a functioning world, not decorative quest dispensers. They have their own identities, biographies, personalities, occupations, relationships, knowledge, loyalties, resources and goals. They can make decisions and initiate events without waiting for the player.

The player is part of the world, not its center. The world continues through simplified simulation when the player is elsewhere or offline.

## 2. Individual NPC identity

**Candidate design:**
- Each significant NPC has a biography, history, motivations, personality traits, routine, relationships and personal goals.
- NPCs may have secrets about their past, identity, loyalties or actions.
- A secret is not automatically shown in a character panel. The player discovers it through conversations, observation, quests, documents, relationships, investigations, specific items or contextual actions.
- Trust alone does not necessarily reveal every secret. Discovery conditions differ by NPC.
- Some secrets may remain undiscovered during a playthrough. If an NPC dies or leaves, clues may still survive through records, relatives, witnesses or objects, but this is not guaranteed.
- NPCs know only what they observed or plausibly learned through available channels. They are not omniscient.

Example concept: an apparently retired villager may have played a role in an ancient royal event. The player must discover clues and build a credible relationship before learning the history. This is an example, not fixed lore.

## 3. NPC knowledge and information limits

The following information-flow principles are **Approved**:
- Information spreads through social connections and does not appear in all NPCs' knowledge simultaneously.
- Each NPC maintains an individual knowledge picture with source history.
- Direct witnesses may retain more detail than NPCs receiving repeated retellings.
- Rumors can lose precision or become distorted, but not every transmission must distort.
- Rumor is not evidence of a specific crime.

A high social rank or large network can increase access and reach, but does not guarantee accuracy. A socially isolated witness can still know precise details. An NPC may know a person's face but not their name, or know a name without being able to identify the person visually.

## 4. Relationships, trust and reputation

Keep these systems separate:

1. **Personal trust / relationship:** the relationship between one player and one specific NPC. It is not inherited through acquaintances.
2. **Community reputation:** how a region or social community evaluates the player's known actions.
3. **Organization standing:** the player's standing with a guild, faction, guard, cult or other organization.
4. **Fame / awareness:** how widely an event or identity is known.
5. **Wanted status:** whether a specific organization is actively seeking the player.
6. **Bounty:** resources a specific organization offers for capture or reliable information.

Public reputation may affect initial attitude or access, but it never replaces personal trust. Being famous does not make every NPC trust the player. Being unknown locally does not prevent one NPC from trusting the player.

A recommendation or introduction can create an opportunity to meet a higher-status person, but it does not transfer trust. The introduced NPC decides independently.

## 5. Organizations and hidden loyalties

**Candidate design:**

Organizations have leadership, goals, resources, allies, rivals, operations, internal rules and internal conflicts. Members can have different levels of loyalty.

Possible NPC states include:
- public member of one organization;
- secretly cooperating with a rival organization;
- taking bribes for personal benefit;
- acting as an informant;
- concealing a relationship or past action;
- leaving or changing allegiance after plausible causes and consequences.

A guard who secretly cooperates with a cult is one possible story pattern. It does not mean every guard is corrupt or that membership in an organization proves involvement in a specific crime.

An organization does not automatically protect every member. It weighs its interests, resources, risks and evidence. A member may be abandoned if protecting them is too costly or harmful to the organization.

## 6. NPC response and counterplay

NPC reactions depend on:
- their actual knowledge and confidence in sources;
- personality, fears, motives and loyalties;
- relationship with the player;
- organization and social position;
- available time, resources and nearby allies;
- perceived risk and consequences.

Possible responses include helping, refusing service, denying an accusation, asking for evidence, seeking allies, reporting to an organization, accepting a bribe, hiding information, fleeing, negotiating or confronting the player. These are contextual options, not a universal script. NPCs cannot perform actions for which they lack access, capability or resources.

A secret affiliation is not proof of guilt in a particular event. A person can be a cult contact and still be innocent of the specific accusation under investigation.

## 7. Investigations and evidence boundaries

- Player accusations alone do not establish guilt.
- Rumors can affect opinions and decisions but are not verified evidence.
- Evidence must retain provenance: who found it, where, when, from what source and through what chain.
- Evidence validation evaluates authenticity, independent corroboration and contradictions; it does not itself decide guilt.
- Investigation outcomes must distinguish that an event occurred from proving that a specific suspect caused it.
- Honest mistakes, incomplete testimony and conflicting memories are not automatically malicious fabrication.
- Deliberate evidence fabrication or knowingly false accusation requires proof before a punitive outcome.

The detailed investigation state machine and trust consequences remain to be implemented and reviewed.

## 8. Autonomous world simulation

**Candidate design:**
- NPCs work, trade, socialize, form relationships, argue, change occupations and move when their circumstances support it.
- Factions can cooperate, compete, split, lose influence or change leadership.
- Caravans travel; routes can become unsafe; settlements react to supply changes.
- Other adventurers or NPC groups may complete tasks or defeat threats without the player.
- Some unique events may happen once in a world. A player can miss them by not being present.
- The world may develop independently and also react causally to player actions.

Example: ignoring a bandit threat may lead to caravan losses, supply shortages and local price pressure. Clearing the threat may improve route safety, restore trade and cause a connected faction to investigate the change. These consequences are candidates for simulation, not guaranteed scripts.

## 9. Performance architecture

Do not simulate every NPC at full fidelity all the time.

- Significant nearby NPCs: fuller AI, relationships and relevant memory within the performance budget.
- Distant NPCs: Low-Tick or aggregate updates.
- Inactive regions: elapsed-time simulation using summarized state transitions.
- Persist important events and state changes; omit purely decorative actions where safe.
- Profile memory, CPU, network and save costs before increasing population.

Low-Tick Simulation for distant NPCs is Approved as a principle. Exact tick rates and population targets remain Targets to measure.

## 10. Implementation stages

1. Define stable NPC identity and profile schema.
2. Add schedules, occupation and small local social graph.
3. Connect world events to direct observations and individual knowledge.
4. Add relationship-specific trust and community/organization reputation separately.
5. Add organizations, roles, goals and bounded resources.
6. Add hidden biographies and secret-discovery conditions.
7. Add contextual NPC counterplay and autonomous event scheduling.
8. Integrate evidence/investigation after provenance and authority boundaries are stable.
9. Profile low-tick simulation and persistence before scaling.

Do not attempt all systems in one implementation step. Every new mechanic stays Candidate or Experimental until the owner approves a status change.
