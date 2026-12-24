extends SceneTree
## Headless tests for Trust Core Stage 1.
## Run from the repository root:
## godot --headless --path . --script res://tests/trust/test_trust_service.gd

const TrustServiceScript = preload("res://src/trust/trust_service.gd")

var failures: int = 0


func _initialize() -> void:
	call_deferred("_run_tests")


func _run_tests() -> void:
	var service = TrustServiceScript.new()
	_check(service.load_rank_config(), "loads candidate rank configuration")
	_check(is_equal_approx(service.get_trust("player_01", "npc_01"), 0.0), "unknown relationship starts at zero")
	var first: Dictionary = service.apply_delta("player_01", "npc_01", 25.0, "op-001")
	_check(bool(first["applied"]), "applies a valid trust change")
	_check(is_equal_approx(float(first["current_value"]), 25.0), "stores the resulting trust value")
	_check(is_equal_approx(service.get_trust("player_01", "npc_01"), 25.0), "reads trust for the subject-target pair")
	var duplicate: Dictionary = service.apply_delta("player_01", "npc_01", 25.0, "op-001")
	_check(not bool(duplicate["applied"]), "rejects a duplicate operation ID")
	_check(str(duplicate["reason"]) == "duplicate_operation", "reports duplicate operation reason")
	_check(is_equal_approx(service.get_trust("player_01", "npc_01"), 25.0), "duplicate operation does not change trust")
	var rank: Dictionary = service.get_rank_for_profile("player_01", "npc_01")
	_check(str(rank.get("id", "")) == "acquaintance", "resolves the configured rank")
	var second_target: Dictionary = service.apply_delta("player_01", "npc_02", 10.0, "op-002")
	_check(bool(second_target["applied"]), "tracks a separate target independently")
	_check(is_equal_approx(service.get_trust("player_01", "npc_02"), 10.0), "separate target has its own trust value")
	_check(is_equal_approx(service.get_trust("player_01", "npc_01"), 25.0), "changing another target leaves the first profile unchanged")
	var decrease: Dictionary = service.apply_delta("player_01", "npc_01", -10.0, "op-003")
	_check(bool(decrease["applied"]), "supports negative trust changes")
	_check(is_equal_approx(service.get_trust("player_01", "npc_01"), 15.0), "applies negative delta")
	var upper_clamp: Dictionary = service.apply_delta("player_01", "npc_01", 200.0, "op-004")
	_check(bool(upper_clamp["applied"]), "accepts a positive change at a normal value")
	_check(is_equal_approx(service.get_trust("player_01", "npc_01"), 100.0), "clamps trust to the upper bound")
	var at_upper_limit: Dictionary = service.apply_delta("player_01", "npc_01", 5.0, "op-005")
	_check(not bool(at_upper_limit["applied"]), "rejects a change that cannot affect the upper-clamped value")
	_check(str(at_upper_limit["reason"]) == "no_effect_at_limit", "reports no-effect-at-limit reason")
	var lower_clamp: Dictionary = service.apply_delta("player_02", "npc_01", -50.0, "op-006")
	_check(not bool(lower_clamp["applied"]), "rejects a negative change that cannot affect a new zero-value profile")
	_check(is_equal_approx(service.get_trust("player_02", "npc_01"), 0.0), "lower clamp leaves trust at zero")
	var invalid_id: Dictionary = service.apply_delta("", "npc_01", 5.0, "op-007")
	_check(not bool(invalid_id["applied"]), "rejects an empty subject ID")
	var invalid_delta: Dictionary = service.apply_delta("player_01", "npc_01", 0.0, "op-008")
	_check(not bool(invalid_delta["applied"]), "rejects a zero delta")
	var snapshot: Dictionary = service.get_profile_snapshot("player_01", "npc_01")
	_check(int(snapshot.get("revision", -1)) == 3, "revision counts only accepted changes")
	_check(str(snapshot.get("last_operation_id", "")) == "op-004", "snapshot records the latest accepted operation")
	if failures == 0:
		print("PASS: TrustService tests completed successfully.")
		quit(0)
	else:
		push_error("FAIL: %d TrustService test(s) failed." % failures)
		quit(1)


func _check(condition: bool, description: String) -> void:
	if condition:
		print("PASS: ", description)
	else:
		failures += 1
		push_error("FAIL: " + description)
