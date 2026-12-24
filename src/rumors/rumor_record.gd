class_name RumorRecord
extends RefCounted
## One NPC-held version of information about a world event; not authoritative proof.

var rumor_id: String = ""
var event_id: String = ""
var parent_rumor_id: String = ""
var sender_npc_id: String = ""
var recipient_npc_id: String = ""
var origin_observer_id: String = ""
var details: Dictionary = {}
var detail_precision: Dictionary = {}
var hop_count: int = 0
var confidence: float = 1.0
var created_at_unix: int = 0


func _init(data: Dictionary = {}) -> void:
	rumor_id = str(data.get("rumor_id", ""))
	event_id = str(data.get("event_id", ""))
	parent_rumor_id = str(data.get("parent_rumor_id", ""))
	sender_npc_id = str(data.get("sender_npc_id", ""))
	recipient_npc_id = str(data.get("recipient_npc_id", ""))
	origin_observer_id = str(data.get("origin_observer_id", ""))
	details = data.get("details", {}).duplicate(true)
	detail_precision = data.get("detail_precision", {}).duplicate(true)
	hop_count = maxi(0, int(data.get("hop_count", 0)))
	confidence = clampf(float(data.get("confidence", 1.0)), 0.0, 1.0)
	created_at_unix = int(data.get("created_at_unix", 0))


func make_snapshot() -> Dictionary:
	return {
		"rumor_id": rumor_id,
		"event_id": event_id,
		"parent_rumor_id": parent_rumor_id,
		"sender_npc_id": sender_npc_id,
		"recipient_npc_id": recipient_npc_id,
		"origin_observer_id": origin_observer_id,
		"details": details.duplicate(true),
		"detail_precision": detail_precision.duplicate(true),
		"hop_count": hop_count,
		"confidence": confidence,
		"created_at_unix": created_at_unix
	}
