# TAYGAN — Mentor Training Prototype

**Status:** technical prototype; exact gameplay thresholds and content are Candidate.  
**Engine:** Godot 4. **Language:** GDScript.

## 1. Approved constraints

- Each playable race has its own starting settlement or starting region.
- Cultural advantages do not prohibit learning skills from other cultures.
- Character development remains classless and supports cross-cultural learning.

These constraints do not approve any specific racial stat bonus, exclusive skill, settlement count or final mentor-access formula.

## 2. Prototype data model

Mentors are described in data/mentors/mentor_catalog.json. Each entry contains a stable mentor ID, display name, home culture, taught skill, region, maximum regional threat, outsider reputation/quest requirements and a cultural context note.

## 3. Access evaluation

MentorTrainingService.evaluate_access(mentor, player, region_snapshot) returns a result dictionary.

1. Reject invalid mentor data.
2. Pause training if regional threat exceeds the configured threshold.
3. Allow a player of the mentor's home culture to use the native learning path.
4. For another culture, require the configured regional reputation and prerequisite quest.
5. Return the skill ID and learning context.

This is an access check only. It does not grant a skill, award experience, consume items or persist player progress.

## 4. Regional integration

The mentor service reads a region snapshot from WorldSimulation and does not mutate regional state. The threat threshold is a prototype rule, not final design. Future models may use local security, active threats, guard availability or mentor-specific story state.

## 5. Test

Run from the repository root:

    godot --headless --path . --script res://tests/mentors/test_mentor_training.gd

The test covers catalog parsing, native access, cross-cultural requirements, denial reasons and threat-based pause.

## 6. Known limits

- Culture IDs are placeholders, not final race names.
- Numeric thresholds are fixtures, not balance values.
- No UI, animation, dialogue, skill unlock, save system, multiplayer authority or anti-cheat is implemented.
- A test is not considered passed until executed in Godot 4.
