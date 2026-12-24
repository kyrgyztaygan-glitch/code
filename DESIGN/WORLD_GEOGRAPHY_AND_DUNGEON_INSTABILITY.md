# TAYGAN — World Geography, Persistent Regions, and Dungeon Instability

**Status:** core direction approved; map, names, exact geography, and numerical tuning remain open.  
**Date:** 2026-12-24

## 1. World presentation and structure

TAYGAN is one large, continuous-feeling medieval-fantasy world for a third-person action MMORPG on PC and mobile. Its geography should feel varied and connected, not like a flat collection of disconnected arenas.

Regions are distinguished by terrain, climate, ecology, architecture, resources, trade routes, history, cultures, settlement patterns, and threats. Travel between regions should communicate distance and transition through roads, passes, rivers, bridges, ports, gates, and wilderness.

Candidate macro-regions for world-map planning:
- central human lands with capitals, market towns, villages, roads, and fortifications;
- ancient forests and elven settlements;
- mountain ranges and dwarven surface/underground settlements;
- steppes, river valleys, and fortified settlements;
- borderlands with abandoned structures and unstable magical sites;
- demon territories with their own settlements, society, resources, and internal interests.

These are planning categories, not a final map or final race-territory assignment. Do not lock borders, scale, travel times, or the number of states without further design.

## 2. World-building rules

1. Every region has a reason to exist: geography, resources, safety, trade, history, or political purpose.
2. Settlements adapt to their environment and inhabitants.
3. Regions are economically and socially connected; roads and routes matter.
4. The world continues when players are absent, using active and background simulation.
5. The same event can be interpreted differently by different NPCs according to their knowledge and motives.
6. Avoid making every region uniformly dangerous or every dungeon demonic.
7. Visual identity must remain readable on both mobile and PC; lower graphical settings must not hide gameplay-critical information.

## 3. Dungeon origins

A dungeon is a persistent world location with provenance, layout, inhabitants, resources, hazards, and a current state. Possible origins include:
- natural caverns or unusual ecosystems;
- abandoned cities, temples, fortresses, tombs, or mines;
- ancient magical structures or sealed experiments;
- demonic influence or proximity to demonic territory;
- occultist activity and deliberate rituals;
- mana-stone deposits or unstable magical formations;
- historical disasters and failed containment systems.

A dungeon's danger is not determined by distance to demon lands alone. A remote ruin may be highly dangerous because of an ancient artefact or a failed experiment; a nearby dungeon may remain stable due to containment or low activity.

## 4. Mana and dark-energy model

Track separate concepts rather than one arbitrary difficulty number:
- **source intensity:** strength of the underlying magical/demonic source;
- **mana saturation:** accumulated energy in local mana stones and channels;
- **containment integrity:** condition of seals, barriers, regulators, and stabilising structures;
- **corruption/influence:** degree and nature of external influence, including demonic or occult activity;
- **ecological pressure:** how the environment and creatures have adapted;
- **regional exposure:** effects on nearby roads, settlements, wildlife, and NPC awareness.

The exact equations and thresholds are not approved. They must be tuned through prototypes and avoid runaway growth that makes the world irrecoverable.

## 5. Dungeon state bands

Initial conceptual bands, not player rank requirements:
1. **Dormant / low activity:** traces or limited activity; ordinary exploration may be possible.
2. **Active:** established inhabitants and hazards.
3. **Unstable:** mana saturation or influence changes rooms, creatures, and hazards.
4. **Critical:** containment is failing; nearby routes and settlements may be affected.
5. **Breach:** creatures or magical effects can escape beyond the dungeon boundary.

Not every dungeon must pass through every band. Some remain stable, some are naturally dangerous, and some can be permanently sealed or transformed.

## 6. Mana-stone saturation and consequences

Mana stones may absorb, store, channel, or amplify energy depending on their type and condition. If energy input exceeds safe regulation or containment degrades, saturation rises.

Possible consequences, selected according to dungeon history and ecology:
- altered magical conditions and environmental effects;
- changes in creature activity or migration;
- emergence of new local variants, within authored ecological limits;
- previously sealed rooms becoming accessible;
- damage or changes to containment structures;
- warning signs noticed by scouts, travellers, nearby residents, or guilds;
- eventual breach if critical conditions persist.

Do not make every saturation event spawn arbitrary monsters. Each change needs a plausible cause and a compatible creature/ecology.

## 7. Breach and regional response

A breach is a world event, not merely a monster spawn. It can:
- threaten roads, farms, mines, trade routes, and settlements;
- create reports, rumours, and requests for help;
- prompt guild contracts or government response;
- cause NPC-led scouting, evacuation, defence, containment, or retreat;
- attract opportunistic factions, researchers, merchants, or cultists;
- leave lasting damage or create new opportunities after resolution.

NPC response depends on available knowledge, capability, resources, leadership, distance, and motive. No omniscient universal response. If players do not intervene, NPCs may succeed, fail, partially contain the threat, or choose another reasonable response.

Player outcomes should not be the only possible resolution. Avoid forcing participation or making every breach a timed punishment.

## 8. Active/background dungeon simulation

### Active
When players are nearby or an encounter is running, simulate combat, perception, movement, tactical decisions, and local effects at the required frequency.

### Background
When no player is nearby, update meaningful state using elapsed time and scheduled events:
- mana accumulation/decay;
- containment wear or stabilisation;
- creature population and movement at an abstract level;
- faction/occult activity when resources and motives permit;
- nearby NPC awareness and response;
- regional consequences and event records.

On return, calculate the state from stored timestamps, rates, constraints, and intervening events. Preserve causal records. Do not simulate every creature every frame while nobody is present.

## 9. Discovery, warning, and counterplay

Players and NPCs can discover warning signs through observation, reports, records, rumours, or professional expertise. Information must have a plausible source and may be incomplete or distorted.

Possible interventions include investigating the source, repairing or reactivating containment, removing or stabilising mana stones, disrupting an occult operation, negotiating with an interested faction, defending a settlement, or retreating and requesting help. Exact interaction rules and rewards remain to be designed.

## 10. Prototype scope

Build one small test region containing:
- one settlement and nearby wilderness;
- one dungeon with a documented origin;
- one mana source and a few controllable saturation/containment variables;
- one or two creature types;
- a warning/report event;
- an NPC response;
- a background-time simulation test with clients disconnected;
- a player intervention and a persistent outcome.

Measure simulation cost and test whether the state remains coherent after offline intervals before expanding the number of dungeons.

## 11. Open decisions

Exact world map, region names and borders, dungeon count, mana-stone taxonomy, energy equations, creature ecology, breach frequency, intervention mechanics, and rewards remain open. This document defines the framework, not final content values.
