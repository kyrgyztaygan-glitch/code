# TAYGAN — Unified Appearance and Equipment Skin System

**Status:** Approved design direction; art pipeline, UI, compatibility, and implementation pending.  
**Scope:** Player and NPC appearance, weapon/equipment skins, previews, and presentation.

## 1. Design objective

Create one extensible appearance framework for player characters and NPCs. It should support weapon and equipment skins, character customisation, readable previews, and consistent display to other players without changing gameplay balance.

## 2. Player interface

The planned inventory interface may contain distinct panels or tabs:
- Inventory
- Equipment
- Appearance / Customisation
- Shop

The proposed PC key E may open the inventory, but controls must be configurable and remappable. Mobile needs an equivalent touch interface. Do not hard-code a single key across platforms.

## 3. Skin compatibility and preview

- Each base weapon/equipment item declares compatible appearance variants.
- Players can inspect a 3D model, rotate it, zoom, and compare available variants before applying one.
- Where supported by the animation and camera rigs, preview first-person and third-person views. The live game remains third-person-focused; first-person preview does not imply a separate first-person combat mode.
- Applied skins are visible to the owner and other players.
- Preview and rendering should reuse assets efficiently and respect device performance budgets.
- Start with a manageable set of representative weapon/equipment families; expand after the pipeline is proven.

## 4. Gameplay integrity

A skin changes presentation only. It must not alter:
- damage, defence, attack speed, reach, range, or cooldowns;
- hitboxes, collision, movement, or animation timing;
- visibility advantage, silhouette concealment, or readability in competitive encounters;
- gathering, carrying, access, or other gameplay performance.

Server-authoritative item identity and stats remain separate from client-side appearance selection. Clients cannot submit a skin as proof of item ownership or alter authoritative item attributes.

## 5. NPC appearance

NPCs use the same general appearance asset framework where practical. Their clothing, armour, weapons, accessories, and wear patterns may communicate:
- occupation and practical needs;
- regional materials, climate, and local craft traditions;
- organisation, state, military or guild affiliation;
- personal taste, family history, wealth, age of equipment, or past events.

Appearance is not a reliable substitute for actual stats or combat capability. NPCs may wear repaired, inherited, commissioned, standard-issued, or personally modified equipment according to their resources and history.

## 6. Cosmetic sources

Appearance items may come from ordinary gameplay, crafting, achievements, events, discoveries, and the restricted special merchant catalogue. Paid skins are optional cosmetics only; earned cosmetics must remain meaningful and available. No paid skin grants combat advantage or is required for quests, areas, organisations, or core participation.

## 7. Accessibility and performance

- Provide clear contrast and readable silhouettes in combat.
- Avoid cosmetic effects that obscure attacks, hazards, names, or interaction prompts.
- Support graphics-quality settings and lower-end mobile/PC hardware.
- Avoid requiring unique high-resolution assets for every NPC instance; use modular pieces and controlled variation.

## 8. Acceptance criteria

1. A compatible skin can be selected and previewed without changing item stats.
2. The preview supports rotation and zoom.
3. Relevant first-/third-person views are shown only where supported by the asset rigs.
4. Other clients see the selected cosmetic consistently.
5. NPCs can use compatible appearance variants.
6. Server validation prevents client-side cosmetic selection from changing authoritative item stats.
7. The system remains performant on target mobile and modest PC hardware.
