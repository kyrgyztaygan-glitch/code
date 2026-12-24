class_name NpcKnowledgeProfile
extends RefCounted
## Stores only information this NPC has received or directly observed.
## Multiple versions of one event are retained instead of silently merged.

var npc_id: String = ""
var _rumors_by_event: Dictionary = {}


func _init(profile_npc_id: String = "") -> void:
	npc_id = profile_npc_id.strip_edges()


func remember_rumor(rumor: RumorRecord) -> bool:
	if rumor == null or rumor.event_id.is_empty() or rumor.rumor_id.is_empty():
		return false
	if rumor.recipient_npc_id != npc_id:
		return false
	if not _rumors_by_event.has(rumor.event_id):
		_rumors_by_event[rumor.event_id] = []
	var event_rumors: Array = _rumors_by_event[rumor.event_id]
	for existing in event_rumors:
		if str(existing.get("rumor_id", "")) == rumor.rumor_id:
			return false
	event_rumors.append(rumor.make_snapshot())
	return true


func get_rumors_for_event(event_id: String) -> Array:
	var normalized_id := event_id.strip_edges()
	if not _rumors_by_event.has(normalized_id):
		return []
	return _rumors_by_event[normalized_id].duplicate(true)


func knows_event(event_id: String) -> bool:
	return _rumors_by_event.has(event_id.strip_edges())


func has_rumor(rumor_id: String) -> bool:
	for event_rumors in _rumors_by_event.values():
		for rumor_snapshot in event_rumors:
			if str(rumor_snapshot.get("rumor_id", "")) == rumor_id:
				return true
	return false


func get_known_event_ids() -> Array:
	return _rumors_by_event.keys()


func make_snapshot() -> Dictionary:
	return {
		"npc_id": npc_id,
		"known_event_ids": _rumors_by_event.keys(),
		"rumors_by_event": _rumors_by_event.duplicate(true)
	}
