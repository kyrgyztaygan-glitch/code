extends SceneTree
## Run from the repository root:
## godot --headless --path . --script res://tests/rumors/test_rumor_propagation.gd

const RumorServiceScript = preload("res://src/rumors/rumor_propagation_service.gd")
var failures: int = 0


func _initialize() -> void:
	call_deferred("_run_tests")


func _run_tests() -> void:
	var service = RumorServiceScript.new()
	_check(service.register_npc("witness"), "registers the direct witness")
	_check(service.register_npc("merchant"), "registers the merchant")
	_check(service.register_npc("guard"), "registers the guard")
	_check(not service.register_npc("witness"), "rejects duplicate NPC registration")
	_check(service.connect_npcs("witness", "merchant"), "connects witness and merchant")
	_check(service.connect_npcs("merchant", "guard"), "connects merchant and guard")
	_check(not service.connect_npcs("witness", "missing"), "rejects a connection to an unknown NPC")
	var details := {
		"identity": "traveler_17",
		"appearance": "dark cloak, silver hair",
		"action": "saved a caravan",
		"location": "north_road",
		"time": "evening"
	}
	var original_id: String = service.publish_observation("event_caravan_01", "witness", details)
	_check(not original_id.is_empty(), "direct witness can publish an observation")
	var witness_knowledge: Array = service.get_npc_event_knowledge("witness", "event_caravan_01")
	_check(witness_knowledge.size() == 1, "witness retains the original observation")
	_check(witness_knowledge[0]["hop_count"] == 0, "direct observation starts at hop zero")
	_check(is_equal_approx(float(witness_knowledge[0]["detail_precision"]["identity"]), 1.0), "direct witness starts with full identity precision")
	var unauthorized_id: String = service.transmit_rumor(original_id, "witness", "guard")
	_check(unauthorized_id.is_empty(), "rumor cannot jump over a missing social connection")
	var merchant_id: String = service.transmit_rumor(original_id, "witness", "merchant")
	_check(not merchant_id.is_empty(), "witness can transmit to a connected NPC")
	var merchant_knowledge: Array = service.get_npc_event_knowledge("merchant", "event_caravan_01")
	_check(merchant_knowledge.size() == 1, "recipient receives an individual knowledge record")
	_check(merchant_knowledge[0]["hop_count"] == 1, "first transmission increments hop count")
	_check(float(merchant_knowledge[0]["detail_precision"]["identity"]) < 1.0, "identity precision decreases after transmission")
	_check(merchant_knowledge[0]["details"]["identity"] == "traveler_17", "prototype retains detail value while marking reduced precision")
	var guard_id: String = service.transmit_rumor(merchant_id, "merchant", "guard")
	_check(not guard_id.is_empty(), "recipient can pass on the version it actually received")
	var guard_knowledge: Array = service.get_npc_event_knowledge("guard", "event_caravan_01")
	_check(guard_knowledge.size() == 1, "second recipient receives the rumor")
	_check(guard_knowledge[0]["hop_count"] == 2, "second transmission increments hop count again")
	_check(float(guard_knowledge[0]["detail_precision"]["identity"]) < float(merchant_knowledge[0]["detail_precision"]["identity"]), "detail precision continues to decay")
	_check(guard_knowledge[0]["origin_observer_id"] == "witness", "rumor preserves its original observer lineage")
	_check(guard_knowledge[0]["parent_rumor_id"] == merchant_id, "rumor preserves its immediate parent")
	_check(service.get_npc_event_knowledge("outsider", "event_caravan_01").is_empty(), "NPC without a profile has no knowledge")
	if failures == 0:
		print("PASS: rumor propagation tests completed successfully.")
		quit(0)
	else:
		push_error("FAIL: %d rumor propagation test(s) failed." % failures)
		quit(1)


func _check(condition: bool, description: String) -> void:
	if condition:
		print("PASS: ", description)
	else:
		failures += 1
		push_error("FAIL: " + description)
