class_name EvidenceRecord
extends RefCounted
## Registered evidence and its structured claim. Reliability is not a probability of truth.

var evidence_id: String
var evidence_type: String
var source_id: String
var location_id: String
var related_case_id: String
var discovered_by: String
var reliability: float = 0.0
var verified: bool = false
var item_instance_id: String = ""
var deduplication_key: String
var discovery_timestamp: int = 0
var claim_key: String = ""
var claim_value: String = ""
var claim_scope: String = ""
var source_group_id: String = ""


func _init(data: Dictionary) -> void:
	evidence_id = str(data.get("evidence_id", ""))
	evidence_type = str(data.get("evidence_type", ""))
	source_id = str(data.get("source_id", ""))
	location_id = str(data.get("location_id", ""))
	related_case_id = str(data.get("related_case_id", ""))
	discovered_by = str(data.get("discovered_by", ""))
	reliability = clampf(float(data.get("reliability", 0.0)), 0.0, 1.0)
	verified = false
	item_instance_id = str(data.get("item_instance_id", ""))
	deduplication_key = str(data.get("deduplication_key", ""))
	discovery_timestamp = int(data.get("discovery_timestamp", 0))
	claim_key = str(data.get("claim_key", "")).strip_edges()
	claim_value = str(data.get("claim_value", "")).strip_edges()
	claim_scope = str(data.get("claim_scope", "")).strip_edges()
	source_group_id = str(data.get("source_group_id", "")).strip_edges()


func make_snapshot() -> Dictionary:
	return {
		"evidence_id": evidence_id,
		"evidence_type": evidence_type,
		"source_id": source_id,
		"location_id": location_id,
		"related_case_id": related_case_id,
		"discovered_by": discovered_by,
		"reliability": reliability,
		"verified": verified,
		"item_instance_id": item_instance_id,
		"deduplication_key": deduplication_key,
		"discovery_timestamp": discovery_timestamp,
		"claim_key": claim_key,
		"claim_value": claim_value,
		"claim_scope": claim_scope,
		"source_group_id": source_group_id
	}
