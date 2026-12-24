class_name RumorPropagationService
extends RefCounted
## Local prototype for NPC-to-NPC information transfer.
## Production multiplayer must run this logic on the authoritative server.

const RumorRecordScript = preload("res://src/rumors/rumor_record.gd")
const NpcKnowledgeProfileScript = preload("res://src/rumors/npc_knowledge_profile.gd")

const FIELD_RETENTION_PER_HOP := {
	"identity": 0.72,
	"appearance": 0.78,
	"action": 0.82,
	"location": 0.84,
	"time": 0.76
}
const DEFAULT_FIELD_RETENTION := 0.80
const MINIMUM_DETAIL_PRECISION := 0.18
const CONFIDENCE_RETENTION_PER_HOP := 0.92

var _profiles: Dictionary = {}
var _connections: Dictionary = {}
var _rumors: Dictionary = {}
var _next_rumor_number: int = 1


func register_npc(npc_id: String) -> bool:
	var normalized_id := npc_id.strip_edges()
	if normalized_id.is_empty() or _profiles.has(normalized_id):
		return false
	_profiles[normalized_id] = NpcKnowledgeProfileScript.new(normalized_id)
	_connections[normalized_id] = {}
	return true


func connect_npcs(first_npc_id: String, second_npc_id: String, bidirectional: bool = true) -> bool:
	var first_id := first_npc_id.strip_edges()
	var second_id := second_npc_id.strip_edges()
	if first_id == second_id or not _profiles.has(first_id) or not _profiles.has(second_id):
		return false
	_connections[first_id][second_id] = true
	if bidirectional:
		_connections[second_id][first_id] = true
	return true


func publish_observation(event_id: String, observer_npc_id: String, details: Dictionary) -> String:
	var normalized_event_id := event_id.strip_edges()
	var observer_id := observer_npc_id.strip_edges()
	if normalized_event_id.is_empty() or not _profiles.has(observer_id) or details.is_empty():
		return ""
	var precision: Dictionary = {}
	for detail_key in details.keys():
		precision[str(detail_key)] = 1.0
	var rumor_id := _make_rumor_id()
	var rumor = RumorRecordScript.new({
		"rumor_id": rumor_id,
		"event_id": normalized_event_id,
		"sender_npc_id": observer_id,
		"recipient_npc_id": observer_id,
		"origin_observer_id": observer_id,
		"details": details,
		"detail_precision": precision,
		"hop_count": 0,
		"confidence": 1.0,
		"created_at_unix": int(Time.get_unix_time_from_system())
	})
	_rumors[rumor_id] = rumor
	_profiles[observer_id].remember_rumor(rumor)
	return rumor_id


func transmit_rumor(rumor_id: String, sender_npc_id: String, recipient_npc_id: String) -> String:
	var sender_id := sender_npc_id.strip_edges()
	var recipient_id := recipient_npc_id.strip_edges()
	if not _rumors.has(rumor_id):
		return ""
	if not _profiles.has(sender_id) or not _profiles.has(recipient_id):
		return ""
	var sender_connections: Dictionary = _connections.get(sender_id, {})
	if not sender_connections.has(recipient_id):
		return ""
	var parent = _rumors[rumor_id]
	if parent.recipient_npc_id != sender_id:
		return ""
	if not _profiles[sender_id].has_rumor(rumor_id):
		return ""
	var next_details: Dictionary = {}
	var next_precision: Dictionary = {}
	for detail_key in parent.details.keys():
		var key := str(detail_key)
		var retention := float(FIELD_RETENTION_PER_HOP.get(key, DEFAULT_FIELD_RETENTION))
		var precision := float(parent.detail_precision.get(key, 1.0)) * retention
		if precision >= MINIMUM_DETAIL_PRECISION:
			next_details[key] = parent.details[detail_key]
			next_precision[key] = precision
	if next_details.is_empty():
		return ""
	var child_id := _make_rumor_id()
	var child = RumorRecordScript.new({
		"rumor_id": child_id,
		"event_id": parent.event_id,
		"parent_rumor_id": parent.rumor_id,
		"sender_npc_id": sender_id,
		"recipient_npc_id": recipient_id,
		"origin_observer_id": parent.origin_observer_id,
		"details": next_details,
		"detail_precision": next_precision,
		"hop_count": parent.hop_count + 1,
		"confidence": parent.confidence * CONFIDENCE_RETENTION_PER_HOP,
		"created_at_unix": int(Time.get_unix_time_from_system())
	})
	_rumors[child_id] = child
	_profiles[recipient_id].remember_rumor(child)
	return child_id


func get_rumor_snapshot(rumor_id: String) -> Dictionary:
	if not _rumors.has(rumor_id):
		return {}
	return _rumors[rumor_id].make_snapshot()


func get_npc_event_knowledge(npc_id: String, event_id: String) -> Array:
	var normalized_id := npc_id.strip_edges()
	if not _profiles.has(normalized_id):
		return []
	return _profiles[normalized_id].get_rumors_for_event(event_id)


func get_npc_knowledge_snapshot(npc_id: String) -> Dictionary:
	var normalized_id := npc_id.strip_edges()
	if not _profiles.has(normalized_id):
		return {}
	return _profiles[normalized_id].make_snapshot()


func _make_rumor_id() -> String:
	var result := "rumor_%06d" % _next_rumor_number
	_next_rumor_number += 1
	return result
