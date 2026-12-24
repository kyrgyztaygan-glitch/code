# TAYGAN — NPC Psychology, Individuality, and Knowledge Boundaries

**Status:** Approved design foundation; implementation details remain subject to profiling and testing.  
**Scope:** All NPCs, from ordinary residents to rulers and faction leaders.  
**Related:** `DESIGN/LIVING_WORLD_AND_ECONOMY.md`, `DESIGN/SOCIAL_INTELLIGENCE_GUILD_ACCESS_AND_SHADOW_FACTIONS.md`.

## 1. Design objective

NPCs are inhabitants of the world, not quest terminals. Every NPC has an individual identity, history, family and social ties where applicable, personality, knowledge, goals, routines, emotional state, relationships, and the ability to make decisions within the limits of their role and resources.

This applies to ordinary residents as well as prominent characters such as teachers, guild leaders, nobles, and rulers. Importance changes simulation depth and narrative impact, not whether an NPC has an identity.

The game simulates plausible human-like behaviour. It does not claim that software literally experiences human consciousness or feelings.

## 2. Approved principles

1. **Individual life history:** each NPC has a personal history. Family and household relationships may be represented where appropriate. Family members are independent NPCs with their own identities and goals, not merely relationship labels.
2. **Individual knowledge:** NPCs have different knowledge based on their experience, observation, role, records, and information received from credible sources.
3. **Personal goals:** each NPC has their own intentions, priorities, obligations, needs, and plans.
4. **Contextual emotion:** the same event can cause different reactions depending on personality, interpretation, current state, and circumstances.
5. **Multi-dimensional relationships:** friendship is not one universal score. Trust, respect, affection/liking, gratitude, fear, suspicion, and resentment are distinct dimensions.
6. **Earned trust and approval:** players build trust and personal regard through consistent behaviour, fulfilling promises, helping, respecting boundaries, and completing relevant obligations. No single generic interaction should automatically grant full trust.
7. **Moral independence:** a dishonest, cruel, selfish, or otherwise harmful NPC may still trust or favour a player. Trust does not imply goodness, loyalty, or shared values.
8. **Social learning:** NPCs can learn by observing actions and their consequences when they have the opportunity, attention, ability, and motivation to do so.
9. **Habits and routines:** NPCs have recurring schedules, preferences, work habits, and household routines, but can adapt to disruptions and important events.
10. **Bounded knowledge:** NPCs only know information available to them at the current simulation time through their own perception, memory, records they can access, or plausible information channels. They do not read hidden server state or know future events.
11. **Unequal change rates:** mood and immediate opinions can change relatively quickly; habits and trust require evidence over time; core personality traits are comparatively stable and change only through sustained, meaningful experiences.
12. **Fallibility:** NPCs may misunderstand, forget, hold false beliefs, make poor decisions, or act emotionally. Their knowledge is not identical to objective world truth.
13. **Autonomous activity:** NPCs continue their lives and participate in world events without requiring the player to be present.

## 3. Personality model

Use the Big Five as a flexible starting framework, not as five rigid NPC classes:

- Openness to experience
- Conscientiousness
- Extraversion
- Agreeableness
- Emotional stability / inverse neuroticism

Represent traits as continuous values (initially normalized 0.0–1.0). Traits influence action preferences, social behaviour, risk evaluation, learning, and emotional response; they do not dictate a single deterministic response.

Additional authored values, cultural norms, temperament, skills, and personal history may refine an NPC. Do not infer moral alignment directly from a Big Five value.

## 4. Motivation and needs

An NPC can have multiple concurrent motives with different priorities. Candidate motive categories include:

- safety and security;
- food, shelter, health, and household welfare;
- income and material stability;
- family and close relationships;
- belonging and social connection;
- respect, status, and recognition;
- autonomy and control over personal choices;
- mastery, education, and professional achievement;
- curiosity, discovery, and meaning;
- duty, loyalty, justice, revenge, or ideological commitments.

Motives can conflict. A merchant may want profit but avoid a risky route because their family's safety matters more. A guild member may want promotion but refuse to betray a friend.

## 5. Emotional appraisal

Emotion is produced by an NPC's interpretation of an event, not by a universal event-to-emotion lookup. Relevant inputs include:

- what the NPC believes happened;
- whether the event affects their goals or values;
- perceived responsibility and controllability;
- expected consequences;
- relationship to the people involved;
- current stress, fatigue, and emotional state;
- available coping options.

The same event can lead to different reactions. Emotions are stateful and can influence attention, memory encoding, dialogue, and action choice. Avoid reducing all emotions to one happiness meter.

## 6. Relationship dimensions

Store relationships per NPC pair (and optionally per household/faction context), with separate dimensions such as:

- trust;
- respect;
- liking/affection;
- gratitude;
- fear;
- suspicion;
- resentment.

A relationship may contain contradictions: an NPC can respect a player's skill but distrust their motives, or feel gratitude while disliking the player's personality.

Relationship changes should be evidence-based. The significance of an interaction depends on context, credibility, repetition, cost, risk, and the NPC's values. A promise only counts as fulfilled if the NPC has a plausible way to learn that it was fulfilled. Full trust is a long-term state, not a cheap reward.

## 7. Memory and information provenance

Memory entries must distinguish:
- event occurrence time;
- time the NPC learned about it;
- source or witness;
- confidence / credibility;
- whether the information is direct observation, testimony, public record, rumour, or inference;
- whether the NPC later corrected or forgot the information.

An NPC may only act on knowledge delivered to that NPC by the simulation. A server-side event existing in the world database does not automatically make it known to every NPC.

**Temporal invariant:** an NPC must never receive or use information from a future simulation tick. The NPC decision layer must not query omniscient world state as a shortcut. Systems should pass only the knowledge and observations available to that NPC.

For rumours, retain source chains, delay, uncertainty, and possible distortion. Important decisions may require corroboration.

## 8. Social learning

NPCs may learn from observed behaviour when:
- they can perceive the action;
- they attend to it;
- they can understand the relevant skill or behaviour;
- they have an opportunity to practise;
- they are motivated to learn.

Learning is not instant copying. It may require repeated observation, instruction, practice, resources, and time. NPCs can also imitate ineffective behaviour or misunderstand what they saw.

## 9. Habits, routines, and adaptation

Routines should represent likely recurring behaviour (work, meals, rest, training, family time, worship/cultural practices where relevant, social visits, and leisure). Routines are plans, not unbreakable scripts. Emergencies, illness, weather, invitations, obligations, danger, and new goals can interrupt them.

Habits can form or weaken through repetition and reinforcement. Do not require expensive full simulation for every routine at every frame.

## 10. Personality change

Use different rates of change:
- fast: current mood, immediate stress, temporary suspicion;
- medium: current opinion, trust, resentment, habits, goals;
- slow: core personality traits, deep values, long-term temperament.

Large personality changes require sustained experiences or major authored events. A single gift, conversation, or quest completion must not rewrite a character's identity.

## 11. Simulation scale

Use different computational detail without removing NPC agency:
- nearby/important interactions: detailed perception, movement, dialogue, emotional appraisal, and action resolution;
- same region: scheduled and event-driven simulation with reduced physical detail;
- distant regions: abstract time-step simulation of jobs, travel, household needs, trade, relationships, and event outcomes.

Simulation detail may vary with distance and relevance, but causal continuity and persistent consequences must be preserved. Critical world state, economy, progression, and multiplayer decisions should be server-authoritative.

## 12. Technical architecture proposal

Separate these concerns into modules:
- `NPCProfile`: identity, biography, personality, values, family/household references, occupation, skills;
- `NPCMemory`: timestamped facts and events with source and confidence;
- `NPCRelationship`: independent relationship dimensions and evidence-based updates;
- `NPCMind`: needs, current emotional state, goals, and utility-based action selection;
- later modules: perception, schedule, social learning, dialogue, household simulation, and faction decision systems.

The NPC decision system receives a bounded observation/knowledge package. It must not directly inspect all world state. The authoritative server validates actions and writes world events; client-side rendering only presents the resulting state.

## 13. Implementation safeguards

- Avoid storing real-world sensitive personal data. NPC identities and histories are fictional game data.
- Avoid unbounded memory growth: use importance, recency, consolidation, and forgetting rules.
- Avoid exponential relationship storage where possible; instantiate detailed pairwise relationships when needed and use group-level summaries for distant/low-relevance actors.
- Keep random outcomes reproducible where debugging requires it; log decision inputs and chosen action in development builds.
- Do not let a language model or client dictate authoritative economy, combat, inventory, or relationship outcomes.
- NPC dialogue may express beliefs, but dialogue text must be generated from the NPC's actual knowledge and personality state.
- Provide debug inspection for developers: current goals, known facts and sources, relationship dimensions, emotional state, candidate actions, and decision reasons.

## 14. Initial acceptance criteria

A prototype is acceptable when:
1. Two NPCs with different profiles can choose different actions in the same situation.
2. An NPC cannot use a fact before receiving it.
3. A rumour is distinguishable from direct observation and can have lower confidence.
4. Trust and respect can move independently.
5. Repeated reliable behaviour can build trust more than one low-significance interaction.
6. A harmful NPC can trust a player without becoming morally good.
7. A routine can be interrupted by a relevant event and later resume or adapt.
8. An NPC can continue a scheduled activity without the player nearby.
9. The same event can produce different emotional appraisals.
10. A decision can be inspected and explained from the NPC's available information and motives.

## 15. Research foundations

This design adapts general concepts from:
- Big Five personality research;
- Self-Determination Theory and human motivation;
- appraisal approaches to emotion;
- social learning theory;
- BDI (beliefs, desires, intentions) agent architectures;
- utility-based decision systems;
- bounded rationality and multi-agent simulation.

These are design foundations, not claims that a game model perfectly reproduces human psychology. The implementation must be evaluated through observable gameplay tests.
