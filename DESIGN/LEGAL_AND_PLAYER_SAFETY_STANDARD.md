# TAYGAN MMORPG — Legal, Player Safety, Emotional Experience & Monetization Standard

**Status:** Approved design baseline; implementation pending.  
**Scope:** PC and mobile releases, online services, player accounts, NPC systems, community features, monetization, and international distribution.  
**Important:** This is a product-design standard, not a legal opinion or guarantee of platform approval. Requirements must be rechecked against current laws, storefront rules, payment-provider terms, and professional legal advice before each regional launch.

## 1. Product goals

TAYGAN should be a predominantly positive, welcoming MMORPG built around:
- adventure, exploration, discovery, humour, festivals, and shared activities;
- friendship, cooperation, trust, pride, gratitude, affection, and age-appropriate romance;
- a believable world with fear, sadness, jealousy, disappointment, betrayal, grief, hope, empathy, and moral complexity;
- meaningful player choice and consequences without making the overall experience relentlessly bleak.

The game must not use emotional systems to manipulate players into spending money, staying online, or accepting unwanted interactions.

## 2. Emotional experience and personal history

### 2.1 Player experience
The player's emotional experience emerges from authored events, their choices, relationships, discoveries, and interpretation of events. The game may remember significant milestones and present them through journals, dialogue, letters, world reactions, and relationship changes.

Do not claim to diagnose the player or infer real-world mental-health conditions. Track fictional character state and in-game choices only.

### 2.2 NPC emotional state
NPC reactions depend on:
- personality, values, current needs, goals, mood, stress, and circumstances;
- direct experience, witnessed events, testimony, documents, rumours, and the reliability of each source;
- relationship dimensions such as trust, respect, affection, gratitude, fear, suspicion, resentment, and familiarity;
- the NPC's own history, family, organisation, culture, and interests.

Different NPCs may react differently to the same account. A character may empathise, doubt the account, investigate, remain neutral, or exploit the information according to their motives and available evidence. No NPC receives omniscient knowledge.

### 2.3 Consequences and player agency
- Important interactions may create persistent memories and relationship changes.
- Emotional reactions should be contextual, varied, and reversible where plausible.
- A single trivial action should not instantly create deep trust, love, hatred, or permanent loyalty.
- Players should have meaningful ways to clarify misunderstandings, apologise, rebuild trust, or accept that reconciliation may not happen.
- Avoid coercive romance, forced intimacy, or mechanics that punish players for declining a relationship.
- Romance is age-appropriate and non-explicit. No sexualised depiction of minors or sexual content involving underage characters.

### 2.4 Positive-world balance
Dark storylines, crime, corruption, prejudice, political conflict, loss, and betrayal may exist as fictional narrative subjects, but should be balanced with friendship, humour, celebrations, peaceful activities, recovery, community support, and player-driven fun. Avoid graphic presentation and avoid glorifying real-world hatred.

## 3. Monetisation principles

### 3.1 Fairness
- Core progression, essential gameplay, and meaningful participation must not require payment.
- No paid randomised reward mechanics in the baseline design.
- No real-money wagering or cash-prize mechanics.
- No player-to-player cash-out or real-money exchange of game currency/items in the baseline design.
- Avoid pay-to-win advantages; prioritise cosmetic and optional convenience items that do not undermine competitive fairness.
- Display the exact item, total price, currency, and relevant conditions before confirmation. No deceptive urgency, misleading scarcity, or hidden recurring charges.
- Provide purchase history, receipts, support contact, and applicable cancellation/refund information.

### 3.2 Restricted catalogue for the special NPC merchant
The special merchant's real-money catalogue is deliberately small and fixed in scope. The baseline catalogue may contain:
- purely cosmetic character outfits and appearance variations;
- purely cosmetic weapon/armour skins that do not change statistics, hitboxes, attack effects, visibility advantages, or gameplay performance;
- cosmetic emotes, poses, and non-competitive social animations;
- cosmetic mounts or companion appearances only where they provide no speed, carrying, combat, gathering, access, or other gameplay advantage;
- cosmetic profile decorations, titles, banners, and visual effects that do not imply a gameplay rank or grant privileges;
- a limited selection of ordinary, non-rare crafting and production materials that do not grant direct combat advantages or bypass meaningful progression.

Paid materials are an optional convenience only. Every important material must remain obtainable through ordinary gameplay, gathering, crafting, trade, exploration, or other non-paid routes. Do not sell unique, legendary, progression-gating, exceptionally scarce, or combat-power materials; do not sell finished weapons, armour, tools, consumables, healing items, or bundles that directly increase combat power. The material catalogue must not undermine the value of professions, exploration, player trade, or the in-game economy.

The catalogue must not sell:
- levels, experience, talent points, skill unlocks, stat increases, or progression skips;
- rare, unique, legendary, progression-gating, or direct combat-advantage materials;
- weapons, armour, tools, consumables, healing items, or combat advantages;
- premium currency bundles intended to purchase gameplay power;
- loot boxes, paid random draws, mystery packs, or other paid chance-based rewards;
- extra attempts, paid resurrection, paid access to exclusive power progression, or competitive advantages;
- items that can be converted into real money or redeemed for cash or cash-equivalent value.

Purchased cosmetics should be account-bound by default and not transferable, tradeable, auctionable, or dismantlable into valuable gameplay resources. Any future exception requires a separate legal, platform, fraud, and economy review before approval.

All cosmetic items must be obtainable without misleading claims. The game may offer separate earned-in-game cosmetics through play, crafting, achievements, and events. Paid cosmetics must not be required to complete quests, enter areas, join organisations, or participate in meaningful content.

### 3.3 In-world merchant presentation
A small number of special NPC merchants may act as fictional storefronts. Their locations are discovered through the world rather than placed in every settlement. Their catalogues may contain only the eligible cosmetics and limited ordinary materials defined in section 3.2.

Merchant relationship and loyalty may affect ordinary commercial terms:
- A merchant can gradually develop trust in a player through reliable conduct, fulfilled agreements, fair dealing, assistance, and a meaningful interaction history.
- High trust may unlock a modest personal discount on eligible ordinary materials or cosmetic goods.
- Spending money alone must not automatically create trust or friendship. Purchase volume may be a minor commercial signal at most, never the sole or decisive trust input.
- Trust-based discounts must not create arbitrage, infinite currency loops, market manipulation, or a route to bypass material scarcity and progression.
- Discounts and eligibility rules should be transparent enough to avoid deceptive pricing.

A special NPC merchant may act as the fictional storefront:
1. The player chooses an optional shop dialogue category.
2. The merchant presents only the restricted eligible products defined in section 3.2.
3. Before payment, the interface clearly identifies that this is a real-money purchase and displays the actual price, currency, item description, and platform/payment provider.
4. The transaction is completed using the payment method required or permitted by the distribution platform and the user's region.
5. The server validates the transaction receipt before granting the cosmetic item.
6. The grant is idempotent, logged, and recoverable after connection failure.

The NPC is presentation and narrative framing only. It does not change the legal nature of a real-money digital purchase and must not disguise the payment or bypass storefront billing rules.

### 3.4 Platform-aware payment architecture
Use a provider abstraction so each platform can use its permitted payment flow:
- Steam builds: integrate Steam's required in-game purchase flow and Steam Wallet where applicable.
- Google Play builds: use Google Play Billing for digital goods/features unless a documented policy exception applies.
- Apple builds: use Apple's In-App Purchase rules unless a documented regional entitlement or exception applies.
- Other storefronts and direct PC distribution: assess their own current terms, payment-provider rules, consumer-protection duties, tax obligations, and regional law.

For cross-platform entitlements, maintain a server-side purchase ledger and verify each platform's rules for cross-platform access. Never assume that a payment method permitted on one platform is permitted on another.

### 3.5 Financial controls
- Never store raw card details on TAYGAN servers.
- Use established payment processors/storefront billing.
- Protect purchase endpoints against replay, duplicate grants, forged receipts, and account takeover.
- Separate paid currency from earned currency in records and interfaces.
- Keep auditable transaction logs and a support process for missing purchases and refunds.
- Do not target minors with manipulative purchase prompts. Apply age-appropriate purchase safeguards and parental/guardian requirements where applicable.

## 4. Player reports, moderation, and sanctions

### 4.1 Report flow
Players may report another player and select a reason, such as harassment, threats, discriminatory abuse, spam, impersonation, cheating, fraud, or inappropriate user-generated content. They may provide a concise explanation and optional relevant evidence.

A report is an allegation, not proof. A report alone must never automatically trigger a severe sanction.

### 4.2 Review process
- Preserve relevant chat/gameplay evidence for a limited, disclosed retention period.
- Limit access to evidence to authorised moderators.
- Evaluate context, timestamps, available logs, prior verified violations, and the possibility of misunderstanding or malicious reporting.
- Distinguish intentional misconduct from accidental or ambiguous behaviour.
- Provide an appeal route for meaningful sanctions.
- Protect reporters from retaliation and do not disclose their identity unnecessarily.
- Detect repeated malicious or coordinated false reporting; do not punish a player merely because their reports are unpopular.

### 4.3 Proportionate sanctions
Depending on severity, confidence, repetition, and risk, measures may include:
1. no action / insufficient evidence;
2. guidance or warning;
3. content removal or name reset;
4. temporary chat restriction or mute;
5. temporary access suspension;
6. permanent suspension for severe or repeated substantiated violations.

Sanctions must be defined in published community rules. Apply comparable outcomes to comparable cases. Emergency temporary restrictions may be used to prevent immediate harm, with prompt review and an appeal path.

### 4.4 Anti-abuse and transparency
- Rate-limit reports and protect reporting endpoints from spam.
- Record moderator actions, reasons, evidence references, and timestamps.
- Separate moderation permissions from unrestricted economy/account administration where feasible.
- Audit administrator actions affecting accounts, inventory, currency, sanctions, or progression.
- Provide internal review of moderator decisions and a route for appeals.

## 5. Privacy, security, and minors

- Collect only data necessary to operate, secure, support, and improve the game.
- Explain data collection, purposes, retention, sharing, and deletion in clear privacy documentation.
- Apply appropriate access controls, encryption in transit and at rest, secure authentication, and incident-response procedures.
- Do not expose real-world identity, location, contact details, or private account information to other players.
- Provide block, mute, privacy, and communication controls.
- Design age-appropriate defaults and protections for minors; assess age-rating and child-privacy requirements in every target market.
- Do not profile players for sensitive traits or infer real-world psychological conditions from their play.

## 6. Intellectual property and content review

- Use original characters, setting, lore, names, music, art, animations, and interface assets, or obtain documented licences.
- Maintain an asset provenance register with author, source, licence, permitted uses, attribution, and proof of permission.
- Do not copy protected characters, distinctive settings, music, artwork, text, or assets from other games.
- Review user-generated names, guild descriptions, images, and other content under clear rules.
- Keep fictional cultures and organisations distinct from real-world protected groups; do not encourage real-world hatred or harassment.
- Keep depictions non-graphic and age-appropriate; disclose content accurately for rating and storefront review.

## 7. Global release compliance

A worldwide release cannot be cleared by checking only the developer's home jurisdiction. Before enabling each territory, maintain a release checklist covering:
- local consumer law, digital-content terms, refunds, taxes, and payment restrictions;
- privacy, data protection, international data transfers, and retention;
- child-safety and age-rating requirements;
- platform/storefront rules and payment-provider terms;
- accessibility and any applicable local content requirements;
- language, customer support, and legally required disclosures.

Use a region/platform compliance matrix. If a requirement is uncertain, obtain qualified local legal review before enabling sales or distribution in that region. Recheck policies at release and when material updates change payments, chat, data collection, or content.

## 8. Technical safeguards and acceptance criteria

- Server-authoritative validation for purchases, inventory, currency, progression, and sanctions.
- Idempotent purchase processing and receipt verification.
- Audit logs for purchases, refunds, moderation actions, and privileged administrator operations.
- Anti-duplication and economy-integrity checks.
- Reporting, blocking, muting, appeals, and moderator review are testable end-to-end.
- Reports alone do not cause severe automatic punishment.
- NPC knowledge and emotional reactions remain bounded by sources and experience.
- The game remains enjoyable without purchases; no essential progression is paywalled.
- Platform-specific payment integrations are tested separately on each supported storefront.
- Data collection and retention match published privacy disclosures.
- Special merchants sell only eligible cosmetics and limited ordinary materials under section 3.2; automated tests reject rare/progression-gating/combat-advantage materials, power items, consumables, paid currency, and randomised rewards.
- Merchant discounts derive from a bounded trust model and cannot be obtained solely by spending money; economy tests check for arbitrage and currency-generation exploits.

## 9. Decision status

**Approved design baseline:** positive emotional range; context-driven NPC reactions; age-appropriate romance; optional in-world special merchants with a restricted cosmetic and ordinary-material catalogue; transparent real-money purchase confirmation; platform-compliant billing; fair monetisation; privacy and security safeguards; player reporting, evidence-based moderation, proportionate sanctions, and appeals.

**Implementation status:** design specification only until the relevant systems are implemented, tested, and verified in the game repository/build.

**Legal status:** not a guarantee of legality or store approval. Current local and international requirements must be reviewed before release.


## 10. Approved design clarifications — 2026-12-24

### 10.1 Ordinary-material purchases and merchant trust
The limited paid-material allowance in section 3.2 is restricted to ordinary, non-rare crafting/production materials. The following safeguards are mandatory:
- Materials that grant direct combat advantage, unlock unique/legendary power, bypass meaningful exploration/profession progression, or are required to access exclusive progression are excluded.
- All important materials remain obtainable through non-paid gameplay routes.
- Paid material quantities and catalogue rotation must be balanced so that professions, gathering, exploration, and player trade retain meaningful value.
- Merchant discounts may be earned through reliable conduct, fulfilled agreements, fair dealing, assistance, and a sustained relationship history.
- Spending alone must never produce maximum trust, friendship, or privileged personal status. Purchase volume may be only a minor commercial signal.
- Trust discounts must be bounded, disclosed, and tested against arbitrage, resale, market manipulation, and currency-generation exploits.

### 10.2 Earned legendary rewards and progression fairness
- Legendary classes/specialisations, equipment, masks, knowledge, and titles are earned through gameplay, exploration, skill, discovery, and meaningful actions; they are not sold for real money.
- Wealth may provide convenience, access to ordinary services, and faster preparation, but must not be the only route to high character potential or exclusive legendary achievements.
- Players with limited wealth can discover alternative progression routes through hidden conditions, ancient knowledge, challenging trials, NPC mentorship, and world exploration.
- These routes are not guaranteed to be faster or stronger in every case; they provide meaningful alternatives rather than artificial equality.
- No route should require repetitive low-value grinding designed solely to compensate for another player's spending.
- Legendary rewards should emphasise distinctive capabilities and playstyles, not automatically dominate all other equipment.
- Prevent inflation and market concentration through bounded item supply, appropriate binding/trade rules, durability or upkeep only where justified, and server-side economy monitoring. Do not impose arbitrary restrictions without gameplay rationale.

### 10.3 Cosmetic appearance, weapon/armour skins, and NPC presentation
A unified appearance system is planned for player characters and NPCs:
- cosmetic skins may be authored for supported weapon and equipment families, with compatibility declared per base item;
- previews should support a readable 3D inspection, rotation/zoom, and first-/third-person presentation where the relevant camera and animation assets exist;
- applied appearance is visible to the owner and other players, subject to platform performance and accessibility settings;
- cosmetic variants must not alter damage, attack speed, reach, hitboxes, collision, visibility advantage, movement, defensive values, or other gameplay performance;
- NPC appearance variants should communicate occupation, region, organisation, status, personal history, resources, and taste, without making wealth or race a deterministic measure of combat capability;
- the interface may expose inventory, equipment, appearance/customisation, and shop as distinct tabs or panels. The exact key binding (including the proposed E key) remains configurable and must be remappable for PC and mobile.

### 10.4 Earned masks and hidden-world discoveries
A small collection of exceptional masks may be earned only through non-paid discoveries and multi-stage investigation. A discovery chain may distribute incomplete clues across archives, family records, inscriptions, rumours, ruins, and NPC accounts. Players must preserve and compare evidence, infer an approximate location, understand an unusual entrance condition, and complete a thematically appropriate trial.
- Clues must have provenance and coherent links; false or distorted accounts should be distinguishable through corroboration, not arbitrary guessing.
- The journal may preserve discovered sources and player notes; it should not automatically reveal the complete solution or exact coordinates.
- The unusual entrance is a separate puzzle/condition, not merely a hidden marker.
- Some discoveries may support cooperation, but solo participation should remain possible where practical unless a particular group challenge is explicitly designed.
- Masks may grant distinctive non-combat or tightly bounded utility effects, but no direct combat superiority. They are not purchasable.
- NPCs and organisations learn about a discovery only through plausible witnesses, records, rumours, or direct observation.

### 10.5 Social prejudice, merit, and change
Fictional societies and NPCs may hold prejudices based on race, origin, class, wealth, reputation, or social position. These are narrative attitudes, not hard-coded limits on a player's ultimate potential.
- Initial treatment may vary: suspicion, extra scrutiny, exclusion from some social opportunities, or unequal expectations, where supported by the setting and communicated fairly.
- The player can challenge prejudice through demonstrated skill, learning, service, discoveries, reliability, and sustained actions.
- NPC responses remain individual: some revise their views, some remain biased, some become jealous, curious, opportunistic, or supportive.
- Reputational change spreads through credible social networks with delay and distortion; it is not a global instant reputation switch.
- Individual achievements may influence organisations and, over longer periods, local institutions or social norms. Structural change requires accumulated events and participation, not one automatic quest completion.
- No playable race or background is assigned an inherently lower maximum capability by the progression system. Race/culture may provide distinctive starting context and learning opportunities, not a permanent ceiling.
- The design must avoid presenting real-world protected groups as inherently inferior or endorsing real-world hatred.

### 10.6 Scope and implementation status
These are approved design clarifications, not implemented features. They must be converted into scoped prototypes and tested before being described as available gameplay. The exact playable race roster, detailed orc and other race cultures, and their regional histories remain deferred for a later design phase.
