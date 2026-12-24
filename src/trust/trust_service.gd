class_name TrustService
extends RefCounted
## Local, deterministic trust service for Stage 1.
## Production multiplayer authority, durable idempotency and audit storage are out of scope.

const TrustProfileScript = preload("res://src/trust/trust_profile.gd")

var _profiles: Dictionary = {}
var _processed_operation_ids: Dictionary = {}
var _rank_definitions: Array[Dictionary] = []


func load_rank_config(path: String = "res://data/trust/trust_ranks.json") -> bool:
	if not FileAccess.file_exists(path):
		return false
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		return false
	var parser := JSON.new()
	var parse_error := parser.parse(file.get_as_text())
	file.close()
	if parse_error != OK or not (parser.data is Dictionary):
		return false
	var config: Dictionary = parser.data
	var entries: Variant = config.get("ranks", null)
	if not (entries is Array) or entries.is_empty():
		return false
	var validated: Array[Dictionary] = []
	var previous_max := -1
	for entry in entries:
		if not (entry is Dictionary):
			return false
		var rank_id := str(entry.get("id", "")).strip_edges()
		var min_value: int = int(entry.get("min_value", -1))
		var max_value: int = int(entry.get("max_value", -1))
		if rank_id.is_empty() or min_value < 0 or max_value > 100 or min_value > max_value:
			return false
		if min_value <= previous_max:
			return false
		validated.append({
			"id": rank_id,
			"label": str(entry.get("label", rank_id)),
			"min_value": min_value,
			"max_value": max_value
		})
		previous_max = max_value
	_rank_definitions = validated
	return true


func apply_delta(subject_id: String, target_id: String, delta: float, operation_id: String) -> Dictionary:
	var clean_subject := subject_id.strip_edges()
	var clean_target := target_id.strip_edges()
	var clean_operation := operation_id.strip_edges()
	if clean_subject.is_empty() or clean_target.is_empty() or clean_operation.is_empty():
		return _result(false, "invalid_identifier", -1.0, -1.0, clean_operation)
	if is_nan(delta) or is_inf(delta) or is_zero_approx(delta):
		return _result(false, "invalid_delta", -1.0, -1.0, clean_operation)
	if _processed_operation_ids.has(clean_operation):
		return _result(false, "duplicate_operation", get_trust(clean_subject, clean_target), get_trust(clean_subject, clean_target), clean_operation)
	var key := _make_profile_key(clean_subject, clean_target)
	var profile = _profiles.get(key)
	if profile == null:
		profile = TrustProfileScript.new(clean_subject, clean_target)
	var previous_value: float = profile.trust_value
	var next_value: float = clampf(previous_value + delta, 0.0, 100.0)
	if is_equal_approx(previous_value, next_value):
		return _result(false, "no_effect_at_limit", previous_value, previous_value, clean_operation)
	profile.apply_value(next_value, clean_operation)
	_profiles[key] = profile
	_processed_operation_ids[clean_operation] = true
	return _result(true, "applied", previous_value, next_value, clean_operation)


func get_trust(subject_id: String, target_id: String) -> float:
	var key := _make_profile_key(subject_id.strip_edges(), target_id.strip_edges())
	var profile = _profiles.get(key)
	if profile == null:
		return 0.0
	return profile.trust_value


func get_profile_snapshot(subject_id: String, target_id: String) -> Dictionary:
	var key := _make_profile_key(subject_id.strip_edges(), target_id.strip_edges())
	var profile = _profiles.get(key)
	if profile == null:
		return {}
	return profile.make_snapshot()


func get_rank_for_value(value: float) -> Dictionary:
	for rank in _rank_definitions:
		if value >= float(rank["min_value"]) and value <= float(rank["max_value"]):
			return rank.duplicate(true)
	return {}


func get_rank_for_profile(subject_id: String, target_id: String) -> Dictionary:
	return get_rank_for_value(get_trust(subject_id, target_id))


func _make_profile_key(subject_id: String, target_id: String) -> String:
	return JSON.stringify([subject_id, target_id])


func _result(applied: bool, reason: String, previous_value: float, current_value: float, operation_id: String) -> Dictionary:
	return {
		"applied": applied,
		"reason": reason,
		"previous_value": previous_value,
		"current_value": current_value,
		"operation_id": operation_id
	}
