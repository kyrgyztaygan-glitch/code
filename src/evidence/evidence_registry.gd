class_name EvidenceRegistry
extends RefCounted
## Stage 2 in-memory registry. Production registration must be server-authoritative.

const EvidenceRecordScript = preload("res://src/evidence/evidence_record.gd")

var _catalog: Dictionary = {}
var _records: Dictionary = {}
var _deduplication_index: Dictionary = {}


func load_catalog(path: String = "res://data/evidence/evidence_catalog.json") -> bool:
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
	var raw_types: Variant = parser.data.get("types", null)
	if not (raw_types is Array) or raw_types.is_empty():
		return false
	var next_catalog: Dictionary = {}
	for entry in raw_types:
		if not (entry is Dictionary):
			return false
		var type_id := str(entry.get("id", "")).strip_edges()
		var reliability_value: Variant = entry.get("initial_reliability", null)
		if type_id.is_empty() or not (reliability_value is float or reliability_value is int):
			return false
		var reliability := float(reliability_value)
		if is_nan(reliability) or is_inf(reliability) or reliability < 0.0 or reliability > 1.0:
			return false
		if next_catalog.has(type_id):
			return false
		next_catalog[type_id] = {
			"label": str(entry.get("label", type_id)),
			"initial_reliability": reliability,
			"requires_item_instance": bool(entry.get("requires_item_instance", false))
		}
	_catalog = next_catalog
	return true


func register_evidence(data: Dictionary) -> Dictionary:
	if _catalog.is_empty():
		return _result(false, "catalog_not_loaded", "")
	var evidence_id := str(data.get("evidence_id", "")).strip_edges()
	var evidence_type := str(data.get("evidence_type", "")).strip_edges()
	var source_id := str(data.get("source_id", "")).strip_edges()
	var deduplication_key := str(data.get("deduplication_key", "")).strip_edges()
	var discovered_by := str(data.get("discovered_by", "")).strip_edges()
	var item_instance_id := str(data.get("item_instance_id", "")).strip_edges()
	if evidence_id.is_empty() or evidence_type.is_empty() or source_id.is_empty() or deduplication_key.is_empty() or discovered_by.is_empty():
		return _result(false, "missing_required_field", evidence_id)
	if not _catalog.has(evidence_type):
		return _result(false, "unknown_evidence_type", evidence_id)
	if _records.has(evidence_id):
		return _result(false, "duplicate_evidence_id", evidence_id)
	if _deduplication_index.has(deduplication_key):
		return _result(false, "duplicate_deduplication_key", evidence_id)
	var type_config: Dictionary = _catalog[evidence_type]
	if bool(type_config["requires_item_instance"]) and item_instance_id.is_empty():
		return _result(false, "item_instance_id_required", evidence_id)
	var record_data := {
		"evidence_id": evidence_id,
		"evidence_type": evidence_type,
		"source_id": source_id,
		"location_id": str(data.get("location_id", "")).strip_edges(),
		"related_case_id": str(data.get("related_case_id", "")).strip_edges(),
		"discovered_by": discovered_by,
		"reliability": float(type_config["initial_reliability"]),
		"verified": false,
		"item_instance_id": item_instance_id,
		"deduplication_key": deduplication_key,
		"discovery_timestamp": int(data.get("discovery_timestamp", 0)),
		"claim_key": str(data.get("claim_key", "")).strip_edges(),
		"claim_value": str(data.get("claim_value", "")).strip_edges(),
		"claim_scope": str(data.get("claim_scope", "")).strip_edges(),
		"source_group_id": str(data.get("source_group_id", "")).strip_edges()
	}
	var record = EvidenceRecordScript.new(record_data)
	_records[evidence_id] = record
	_deduplication_index[deduplication_key] = evidence_id
	return _result(true, "registered", evidence_id)


func get_evidence(evidence_id: String) -> Dictionary:
	var record = _records.get(evidence_id)
	if record == null:
		return {}
	return record.make_snapshot()


func get_evidence_ids_for_case(case_id: String) -> Array[String]:
	var result: Array[String] = []
	for evidence_id in _records:
		var record = _records[evidence_id]
		if record.related_case_id == case_id:
			result.append(evidence_id)
	result.sort()
	return result


func get_count() -> int:
	return _records.size()


## Intended only for the authoritative validator/service layer; clients must never call this.
func set_verified_by_validator(evidence_id: String, value: bool) -> bool:
	var record = _records.get(evidence_id)
	if record == null:
		return false
	record.verified = value
	return true


func _result(registered: bool, reason: String, evidence_id: String) -> Dictionary:
	return {"registered": registered, "reason": reason, "evidence_id": evidence_id}
