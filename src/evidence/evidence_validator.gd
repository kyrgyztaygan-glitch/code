class_name EvidenceValidator
extends RefCounted
## Stage 3 prototype. Inputs representing source and item registries must come from trusted server services.
## This module evaluates evidence quality; it never issues an investigation verdict.

const INDIRECT_TYPES := ["testimony", "rumor", "event"]


func validate_case(
	registry: EvidenceRegistry,
	case_id: String,
	source_registry: Dictionary,
	item_registry: Dictionary = {}
) -> Dictionary:
	if registry == null or case_id.strip_edges().is_empty():
		return _failure("invalid_input")
	var evidence_ids := registry.get_evidence_ids_for_case(case_id)
	var records: Array[Dictionary] = []
	for evidence_id in evidence_ids:
		var record := registry.get_evidence(evidence_id)
		if not record.is_empty():
			records.append(record)

	var conflicts := _find_conflicts(records)
	var results: Array[Dictionary] = []
	for record in records:
		var result := _validate_record(record, records, conflicts, source_registry, item_registry)
		registry.set_verified_by_validator(str(record["evidence_id"]), str(result["status"]) == "verified")
		results.append(result)

	return {
		"valid": true,
		"case_id": case_id,
		"evidence_count": results.size(),
		"conflicts": conflicts,
		"results": results,
		"verdict": null
	}


func _validate_record(
	record: Dictionary,
	records: Array[Dictionary],
	conflicts: Array[Dictionary],
	source_registry: Dictionary,
	item_registry: Dictionary
) -> Dictionary:
	var evidence_id := str(record.get("evidence_id", ""))
	var source_id := str(record.get("source_id", ""))
	var source: Dictionary = source_registry.get(source_id, {})
	if source.is_empty() or not bool(source.get("exists", false)):
		return _result(evidence_id, "rejected", "unknown_source", 0, conflicts)
	if not bool(source.get("authentic", false)):
		return _result(evidence_id, "rejected", "source_not_authentic", 0, conflicts)
	var claim_key := str(record.get("claim_key", ""))
	var claim_value := str(record.get("claim_value", ""))
	var claim_scope := str(record.get("claim_scope", ""))
	var source_group_id := str(record.get("source_group_id", ""))
	if claim_key.is_empty() or claim_value.is_empty() or claim_scope.is_empty() or source_group_id.is_empty():
		return _result(evidence_id, "rejected", "incomplete_claim_metadata", 0, conflicts)

	var related_conflicts := _conflicts_for_evidence(evidence_id, conflicts)
	if not related_conflicts.is_empty():
		return _result(evidence_id, "conflicted", "contradictory_claims", 0, related_conflicts)

	var evidence_type := str(record.get("evidence_type", ""))
	if evidence_type == "item":
		var item_id := str(record.get("item_instance_id", ""))
		var item: Dictionary = item_registry.get(item_id, {})
		if item_id.is_empty() or item.is_empty() or not bool(item.get("exists", false)) or not bool(item.get("authentic", false)):
			return _result(evidence_id, "rejected", "item_instance_not_authenticated", 0, [])
		return _result(evidence_id, "verified", "authenticated_physical_evidence", 1, [])
	if evidence_type == "document":
		if bool(source.get("signature_valid", false)):
			return _result(evidence_id, "verified", "official_signature_valid", 1, [])
		return _result(evidence_id, "supported", "official_signature_not_validated", 0, [])

	if evidence_type in INDIRECT_TYPES:
		var groups := _independent_support_groups(record, records, source_registry, conflicts)
		# groups contains only corroborating groups distinct from the target record's group.
		# One additional independent group means two distinct groups in total.
		if groups.size() >= 1:
			return _result(evidence_id, "verified", "independently_corroborated", groups.size(), [])
		return _result(evidence_id, "supported", "awaiting_independent_confirmation", groups.size(), [])

	return _result(evidence_id, "supported", "category_has_no_verification_rule", 0, [])


func _find_conflicts(records: Array[Dictionary]) -> Array[Dictionary]:
	var conflicts: Array[Dictionary] = []
	for i in range(records.size()):
		var left: Dictionary = records[i]
		for j in range(i + 1, records.size()):
			var right: Dictionary = records[j]
			if str(left.get("claim_key", "")) != str(right.get("claim_key", "")):
				continue
			if str(left.get("claim_scope", "")) != str(right.get("claim_scope", "")):
				continue
			var left_value := str(left.get("claim_value", ""))
			var right_value := str(right.get("claim_value", ""))
			if left_value.is_empty() or right_value.is_empty() or left_value == right_value:
				continue
			conflicts.append({
				"claim_key": str(left.get("claim_key", "")),
				"claim_scope": str(left.get("claim_scope", "")),
				"evidence_ids": [str(left.get("evidence_id", "")), str(right.get("evidence_id", ""))],
				"values": [left_value, right_value],
				"reason": "same_claim_scope_has_different_values"
			})
	return conflicts


func _conflicts_for_evidence(evidence_id: String, conflicts: Array[Dictionary]) -> Array[Dictionary]:
	var result: Array[Dictionary] = []
	for conflict in conflicts:
		if evidence_id in conflict.get("evidence_ids", []):
			result.append(conflict)
	return result


func _independent_support_groups(
	target: Dictionary,
	records: Array[Dictionary],
	source_registry: Dictionary,
	conflicts: Array[Dictionary]
) -> Array[String]:
	var groups: Array[String] = []
	for candidate in records:
		if str(candidate.get("evidence_id", "")) == str(target.get("evidence_id", "")):
			continue
		if str(candidate.get("claim_key", "")) != str(target.get("claim_key", "")):
			continue
		if str(candidate.get("claim_scope", "")) != str(target.get("claim_scope", "")):
			continue
		if str(candidate.get("claim_value", "")) != str(target.get("claim_value", "")):
			continue
		var candidate_id := str(candidate.get("evidence_id", ""))
		if not _conflicts_for_evidence(candidate_id, conflicts).is_empty():
			continue
		var source_id := str(candidate.get("source_id", ""))
		var source: Dictionary = source_registry.get(source_id, {})
		if source.is_empty() or not bool(source.get("exists", false)) or not bool(source.get("authentic", false)):
			continue
		var group_id := str(candidate.get("source_group_id", ""))
		if group_id.is_empty() or group_id == str(target.get("source_group_id", "")):
			continue
		if group_id not in groups:
			groups.append(group_id)
	return groups


func _result(
	evidence_id: String,
	status: String,
	reason: String,
	independent_group_count: int,
	conflicts: Array
) -> Dictionary:
	return {
		"evidence_id": evidence_id,
		"status": status,
		"reason": reason,
		"independent_group_count": independent_group_count,
		"conflicts": conflicts
	}


func _failure(reason: String) -> Dictionary:
	return {"valid": false, "reason": reason, "evidence_count": 0, "conflicts": [], "results": [], "verdict": null}
