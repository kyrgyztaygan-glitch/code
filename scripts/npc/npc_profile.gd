extends Resource
class_name NPCProfile
## Persistent authored identity and relatively stable traits for one fictional NPC.
## Dynamic state (memory, emotions, relationships) belongs in separate runtime systems.

@export var npc_id: StringName
@export var display_name: String
@export var race: StringName
@export_range(0, 200, 1) var age: int = 25
@export var occupation: StringName
@export_multiline var biography: String
@export var family_member_ids: Array[StringName] = []
@export var values: Array[StringName] = []
@export var long_term_motives: Array[StringName] = []

## Big Five-inspired continuous traits, normalized to 0.0..1.0.
@export_range(0.0, 1.0, 0.01) var openness: float = 0.5
@export_range(0.0, 1.0, 0.01) var conscientiousness: float = 0.5
@export_range(0.0, 1.0, 0.01) var extraversion: float = 0.5
@export_range(0.0, 1.0, 0.01) var agreeableness: float = 0.5
@export_range(0.0, 1.0, 0.01) var emotional_stability: float = 0.5

## Authored preferences can be interpreted by decision systems without
## forcing a single deterministic behaviour.
@export var preferences: Dictionary = {}

func get_personality_vector() -> Dictionary:
	return {
		"openness": openness,
		"conscientiousness": conscientiousness,
		"extraversion": extraversion,
		"agreeableness": agreeableness,
		"emotional_stability": emotional_stability
	}
