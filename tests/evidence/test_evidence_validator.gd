extends SceneTree
## Headless tests for EvidenceValidator Stage 3.
## Run: godot --headless --path . --script res://tests/evidence/test_evidence_validator.gd

const EvidenceRegistryScript = preload("res://src/evidence/evidence_registry.gd")
const EvidenceValidatorScript = preload("res://src/evidence/evidence_validator.gd")

var failures: int = 0


func _initialize() -> void:
	call_deferred("_run_tests")


func _run_tests() -> void:
	var registry = EvidenceRegistryScript.new()
	_check(registry.load_catalog(), "loads evidence catalog")
	var sources := {
		"npc_a": {"exists": true, "authentic": true},
		"npc_b": {"exists": true, "authentic": true},
		"npc_c": {"exists": true, "authentic": true},
		"archive": {"exists": true, "authentic": true, "signature_valid": true},
		"unknown_placeholder": {"exists": false, "authentic": false},
		"physical_source": {"exists": true, "authentic": true}
	}
	var items := {"item-uuid-seal": {"exists": true, "authentic": true}}
	_register(registry, "testimony-a", "testimony", "npc_a", "group-a", "case-1", "caravan_departure", "caravan-7", "12:00")
	_register(registry, "testimony-b", "testimony", "npc_b", "group-b", "case-1", "caravan_departure", "caravan-7", "12:00")
	_register(registry, "testimony-c", "testimony", "npc_c", "group-a", "case-1", "caravan_departure", "caravan-7", "12:00")
	var validator = EvidenceValidatorScript.new()
	var corroboration: Dictionary = validator.validate_case(registry, "case-1", sources, items)
	_check(bool(corroboration["valid"]), "validates a case")
	_check(_status(corroboration, "testimony-a") == "verified", "one additional independent source group verifies testimony")
	_check(int(_result_for(corroboration, "testimony-a").get("independent_group_count", 0)) == 1, "same source group is not counted twice")

	var echo_registry = EvidenceRegistryScript.new()
	echo_registry.load_catalog()
	_register(echo_registry, "echo-a", "testimony", "npc_a", "tavern-rumor", "case-echo", "cult_activity", "cellar-3", "cultists seen")
	_register(echo_registry, "echo-b", "testimony", "npc_b", "tavern-rumor", "case-echo", "cult_activity", "cellar-3", "cultists seen")
	var echo_result: Dictionary = validator.validate_case(echo_registry, "case-echo", sources, items)
	_check(_status(echo_result, "echo-a") == "supported", "same rumor group does not verify testimony")

	var conflict_registry = EvidenceRegistryScript.new()
	conflict_registry.load_catalog()
	_register(conflict_registry, "time-noon", "testimony", "npc_a", "group-a", "case-conflict", "departure_time", "caravan-9", "12:00")
	_register(conflict_registry, "time-evening", "document", "archive", "archive-group", "case-conflict", "departure_time", "caravan-9", "18:00")
	var conflict_result: Dictionary = validator.validate_case(conflict_registry, "case-conflict", sources, items)
	_check(conflict_result["conflicts"].size() == 1, "detects a direct claim contradiction")
	_check(_status(conflict_result, "time-noon") == "conflicted", "marks the testimony conflicted")
	_check(_status(conflict_result, "time-evening") == "conflicted", "does not automatically prefer the official document")

	var direct_registry = EvidenceRegistryScript.new()
	direct_registry.load_catalog()
	_register(direct_registry, "signed-order", "document", "archive", "archive-group", "case-direct", "order_exists", "order-44", "yes")
	_register(direct_registry, "physical-seal", "item", "physical_source", "item-group", "case-direct", "seal_identity", "seal-9", "royal")
	var direct_result: Dictionary = validator.validate_case(direct_registry, "case-direct", sources, items)
	_check(_status(direct_result, "signed-order") == "verified", "valid official signature allows direct document verification")
	_check(_status(direct_result, "physical-seal") == "verified", "authenticated item instance allows direct physical verification")
	_check(bool(direct_registry.get_evidence("signed-order")["verified"]), "validator applies verified state through registry")
	_check(direct_result.get("verdict", null) == null, "validator does not issue an investigation verdict")

	var invalid_source_registry = EvidenceRegistryScript.new()
	invalid_source_registry.load_catalog()
	_register(invalid_source_registry, "unknown-source", "testimony", "missing-npc", "missing-group", "case-invalid", "claim", "scope", "value")
	var invalid_result: Dictionary = validator.validate_case(invalid_source_registry, "case-invalid", sources, items)
	_check(_status(invalid_result, "unknown-source") == "rejected", "rejects evidence with unknown source")

	var invalid_item_registry = EvidenceRegistryScript.new()
	invalid_item_registry.load_catalog()
	_register(invalid_item_registry, "bad-item", "item", "physical_source", "item-group", "case-bad-item", "item_claim", "seal-10", "forged")
	var bad_item_result: Dictionary = validator.validate_case(invalid_item_registry, "case-bad-item", sources, {})
	_check(_status(bad_item_result, "bad-item") == "rejected", "rejects item evidence without authenticated item registry entry")

	if failures == 0:
		print("PASS: EvidenceValidator tests completed successfully.")
		quit(0)
	else:
		push_error("FAIL: %d EvidenceValidator test(s) failed." % failures)
		quit(1)


func _register(
	registry,
	evidence_id: String,
	evidence_type: String,
	source_id: String,
	source_group_id: String,
	case_id: String,
	claim_key: String,
	claim_scope: String,
	claim_value: String
) -> void:
	var item_id := "item-uuid-seal" if evidence_type == "item" else ""
	var data := {
		"evidence_id": evidence_id,
		"evidence_type": evidence_type,
		"source_id": source_id,
		"discovered_by": "player-test",
		"deduplication_key": "dedup-" + evidence_id,
		"related_case_id": case_id,
		"claim_key": claim_key,
		"claim_scope": claim_scope,
		"claim_value": claim_value,
		"source_group_id": source_group_id,
		"item_instance_id": item_id
	}
	var result: Dictionary = registry.register_evidence(data)
	_check(bool(result["registered"]), "registers " + evidence_id)


func _status(validation: Dictionary, evidence_id: String) -> String:
	return str(_result_for(validation, evidence_id).get("status", ""))


func _result_for(validation: Dictionary, evidence_id: String) -> Dictionary:
	for result in validation.get("results", []):
		if str(result.get("evidence_id", "")) == evidence_id:
			return result
	return {}


func _check(condition: bool, description: String) -> void:
	if condition:
		print("PASS: ", description)
	else:
		failures += 1
		push_error("FAIL: " + description)
