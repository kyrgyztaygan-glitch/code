class_name TrustProfile
extends RefCounted
## In-memory trust state for one subject -> target relationship.
## Prototype only: persistence and server authority are handled in later stages.

var subject_id: String
var target_id: String
var trust_value: float = 0.0
var revision: int = 0
var last_operation_id: String = ""


func _init(p_subject_id: String, p_target_id: String, p_initial_value: float = 0.0) -> void:
	subject_id = p_subject_id
	target_id = p_target_id
	trust_value = clampf(p_initial_value, 0.0, 100.0)


func apply_value(p_new_value: float, p_operation_id: String) -> void:
	trust_value = clampf(p_new_value, 0.0, 100.0)
	revision += 1
	last_operation_id = p_operation_id


func make_snapshot() -> Dictionary:
	return {
		"subject_id": subject_id,
		"target_id": target_id,
		"trust_value": trust_value,
		"revision": revision,
		"last_operation_id": last_operation_id
	}
