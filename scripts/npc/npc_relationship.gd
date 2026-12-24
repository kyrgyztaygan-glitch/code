extends Resource
class_name NPCRelationship
## Relationship state from the perspective of one NPC toward another.
## Values are independent; positive trust does not imply liking or moral approval.

@export var other_npc_id: StringName
@export_range(-100.0, 100.0, 1.0) var trust: float = 0.0
@export_range(-100.0, 100.0, 1.0) var respect: float = 0.0
@export_range(-100.0, 100.0, 1.0) var liking: float = 0.0
@export_range(-100.0, 100.0, 1.0) var gratitude: float = 0.0
@export_range(0.0, 100.0, 1.0) var fear: float = 0.0
@export_range(0.0, 100.0, 1.0) var suspicion: float = 0.0
@export_range(0.0, 100.0, 1.0) var resentment: float = 0.0

## Apply only after a server-validated interaction/evidence event.
## The caller supplies a bounded delta; a single interaction cannot jump to full trust.
func apply_evidence(
	dimension: StringName,
	delta: float,
	evidence_strength: float,
	server_validated: bool
) -> bool:
	if not server_validated:
		return false

	var bounded_delta := clampf(delta, -8.0, 8.0)
	var weight := clampf(evidence_strength, 0.0, 1.0)
	var change := bounded_delta * weight

	match dimension:
		&"trust":
			trust = clampf(trust + change, -100.0, 100.0)
		&"respect":
			respect = clampf(respect + change, -100.0, 100.0)
		&"liking":
			liking = clampf(liking + change, -100.0, 100.0)
		&"gratitude":
			gratitude = clampf(gratitude + change, -100.0, 100.0)
		&"fear":
			fear = clampf(fear + change, 0.0, 100.0)
		&"suspicion":
			suspicion = clampf(suspicion + change, 0.0, 100.0)
		&"resentment":
			resentment = clampf(resentment + change, 0.0, 100.0)
		_:
			return false
	return true


func to_dictionary() -> Dictionary:
	return {
		"other_npc_id": other_npc_id,
		"trust": trust,
		"respect": respect,
		"liking": liking,
		"gratitude": gratitude,
		"fear": fear,
		"suspicion": suspicion,
		"resentment": resentment
	}
