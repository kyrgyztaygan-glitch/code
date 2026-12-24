extends RefCounted
class_name NPCMemory
## Runtime memory for one NPC.
## Facts are added only when an authorized simulation system delivers them.
## This class deliberately has no reference to the global world-state database.

var _facts: Dictionary = {}
var _events: Array[Dictionary] = []

func remember_fact(
	fact_id: StringName,
	value: Variant,
	source_id: StringName,
	source_kind: StringName,
	occurred_at_tick: int,
	learned_at_tick: int,
	confidence: float = 0.5
) -> bool:
	if fact_id == StringName() or source_id == StringName():
		return false
	if occurred_at_tick < 0 or learned_at_tick < 0:
		return false
	if occurred_at_tick > learned_at_tick:
		return false
	if confidence < 0.0 or confidence > 1.0:
		return false

	_facts[fact_id] = {
		"value": value,
		"source_id": source_id,
		"source_kind": source_kind,
		"occurred_at_tick": occurred_at_tick,
		"learned_at_tick": learned_at_tick,
		"confidence": confidence
	}
	return true


func knows_fact(fact_id: StringName) -> bool:
	return _facts.has(fact_id)


func get_fact(fact_id: StringName, current_tick: int) -> Dictionary:
	if not _facts.has(fact_id):
		return {}
	var fact: Dictionary = _facts[fact_id]
	if int(fact.get("learned_at_tick", 0)) > current_tick:
		return {}
	return fact.duplicate(true)


func record_event(
	event_id: StringName,
	event_type: StringName,
	description: String,
	source_id: StringName,
	occurred_at_tick: int,
	learned_at_tick: int,
	importance: float = 0.5
) -> bool:
	if event_id == StringName() or source_id == StringName():
		return false
	if occurred_at_tick < 0 or learned_at_tick < occurred_at_tick:
		return false

	_events.append({
		"event_id": event_id,
		"event_type": event_type,
		"description": description,
		"source_id": source_id,
		"occurred_at_tick": occurred_at_tick,
		"learned_at_tick": learned_at_tick,
		"importance": clampf(importance, 0.0, 1.0)
	})
	return true


func get_recent_events(current_tick: int, limit: int = 20) -> Array[Dictionary]:
	var visible: Array[Dictionary] = []
	for event in _events:
		if int(event.get("learned_at_tick", 0)) <= current_tick:
			visible.append(event.duplicate(true))
	visible.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		return int(a.get("learned_at_tick", 0)) > int(b.get("learned_at_tick", 0))
	)
	if visible.size() > maxi(limit, 0):
		visible.resize(maxi(limit, 0))
	return visible


func forget_fact(fact_id: StringName) -> void:
	_facts.erase(fact_id)


func clear_old_events(before_tick: int) -> void:
	_events = _events.filter(func(event: Dictionary) -> bool:
		return int(event.get("learned_at_tick", 0)) >= before_tick
	)
