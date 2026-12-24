extends SceneTree
## Headless tests for Evidence Registry Stage 2.
## Run: godot --headless --path . --script res://tests/evidence/test_evidence_registry.gd

const EvidenceRegistryScript = preload("res://src/evidence/evidence_registry.gd")
var failures: int = 0


func _initialize() -> void:
	call_deferred("_run_tests")


func _run_tests() -> void:
	var registry = EvidenceRegistryScript.new()
	_check(registry.load_catalog(), "loads evidence catalog")
	_check(registry.get_count() == 0, "starts with an empty registry")
	var document_data := {
		"evidence_id": "evidence-001",
		"evidence_type": "document",
		"source_id": "archive_npc_01",
		"location_id": "capital_archive",
		"related_case_id": "case_caravan_01",
		"discovered_by": "player_01",
		"deduplication_key": "archive-record-778"
	}
	var first: Dictionary = registry.register_evidence(document_data)
	_check(bool(first["registered"]), "registers a valid document")
	_check(registry.get_count() == 1, "increments registry count")
	var stored: Dictionary = registry.get_evidence("evidence-001")
	_check(str(stored.get("evidence_type", "")) == "document", "stores evidence type")
	_check(str(stored.get("source_id", "")) == "archive_npc_01", "stores source provenance")
	_check(not bool(stored.get("verified", true)), "new evidence is unverified")
	_check(is_equal_approx(float(stored.get("reliability", -1.0)), 0.55), "uses catalog reliability instead of caller input")
	var duplicate_id_data: Dictionary = document_data.duplicate(true)
	duplicate_id_data["deduplication_key"] = "different-key"
	var duplicate_id: Dictionary = registry.register_evidence(duplicate_id_data)
	_check(not bool(duplicate_id["registered"]), "rejects duplicate evidence ID")
	_check(str(duplicate_id["reason"]) == "duplicate_evidence_id", "identifies duplicate evidence ID")
	var duplicate_key_data: Dictionary = document_data.duplicate(true)
	duplicate_key_data["evidence_id"] = "evidence-002"
	var duplicate_key: Dictionary = registry.register_evidence(duplicate_key_data)
	_check(not bool(duplicate_key["registered"]), "rejects duplicate deduplication key")
	_check(str(duplicate_key["reason"]) == "duplicate_deduplication_key", "identifies duplicate deduplication key")
	var same_source_different_evidence: Dictionary = document_data.duplicate(true)
	same_source_different_evidence["evidence_id"] = "evidence-003"
	same_source_different_evidence["deduplication_key"] = "archive-record-779"
	var second_from_source: Dictionary = registry.register_evidence(same_source_different_evidence)
	_check(bool(second_from_source["registered"]), "allows distinct evidence from the same source")
	var item_without_instance: Dictionary = {
		"evidence_id": "evidence-item-001",
		"evidence_type": "item",
		"source_id": "world_drop_01",
		"discovered_by": "player_01",
		"deduplication_key": "item-evidence-key-01"
	}
	var missing_item_id: Dictionary = registry.register_evidence(item_without_instance)
	_check(not bool(missing_item_id["registered"]), "requires item_instance_id for material item evidence")
	_check(str(missing_item_id["reason"]) == "item_instance_id_required", "reports missing item instance ID")
	item_without_instance["item_instance_id"] = "item-uuid-001"
	var valid_item: Dictionary = registry.register_evidence(item_without_instance)
	_check(bool(valid_item["registered"]), "registers material evidence with an item instance ID")
	var item_snapshot: Dictionary = registry.get_evidence("evidence-item-001")
	_check(str(item_snapshot.get("item_instance_id", "")) == "item-uuid-001", "stores item instance reference")
	var unknown_type_data: Dictionary = document_data.duplicate(true)
	unknown_type_data["evidence_id"] = "evidence-unknown"
	unknown_type_data["evidence_type"] = "rumor"
	unknown_type_data["deduplication_key"] = "unknown-key"
	var unknown_type: Dictionary = registry.register_evidence(unknown_type_data)
	_check(not bool(unknown_type["registered"]), "rejects an unknown evidence type")
	var missing_fields: Dictionary = registry.register_evidence({"evidence_id": "incomplete"})
	_check(not bool(missing_fields["registered"]), "rejects incomplete evidence data")
	var case_ids: Array[String] = registry.get_evidence_ids_for_case("case_caravan_01")
	_check(case_ids.size() == 2, "lists evidence associated with a case")
	_check(case_ids[0] == "evidence-001" and case_ids[1] == "evidence-003", "returns case evidence IDs in stable sorted order")
	_check(registry.get_evidence("not-found").is_empty(), "returns empty data for an unknown evidence ID")
	_check(registry.get_count() == 3, "rejected registrations do not change registry count")
	if failures == 0:
		print("PASS: EvidenceRegistry tests completed successfully.")
		quit(0)
	else:
		push_error("FAIL: %d EvidenceRegistry test(s) failed." % failures)
		quit(1)


func _check(condition: bool, description: String) -> void:
	if condition:
		print("PASS: ", description)
	else:
		failures += 1
		push_error("FAIL: " + description)
