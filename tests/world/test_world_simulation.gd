extends SceneTree
## Headless smoke/unit test for the local world-simulation scaffold.
## Run from the repository root:
## godot --headless --path . --script res://tests/world/test_world_simulation.gd

const WorldSimulationScript = preload("res://src/world/world_simulation.gd")

var failures: int = 0
var changed_signal_count: int = 0
var last_changed_region: String = ""


func _initialize() -> void:
	call_deferred("_run_tests")


func _run_tests() -> void:
	var simulation = WorldSimulationScript.new()
	root.add_child(simulation)
	simulation.region_state_changed.connect(_on_region_state_changed)
	_check(simulation.register_region("green_valley"), "registers a new region")
	_check(not simulation.register_region("green_valley"), "rejects duplicate region registration")
	_check(not simulation.register_region("   "), "rejects an empty region ID")
	var initial: Dictionary = simulation.get_region_snapshot("green_valley")
	_check(initial.size() == 5, "initial snapshot contains the five expected fields")
	_check(is_equal_approx(float(initial.get("threat_level", -1.0)), 0.0), "initial threat is zero")
	_check(is_equal_approx(float(initial.get("trade_pressure", -1.0)), 0.0), "initial trade pressure is zero")
	_check(is_equal_approx(float(initial.get("security_level", -1.0)), 1.0), "initial security is one")
	_check(int(initial.get("revision", -1)) == 0, "initial revision is zero")
	_check(simulation.apply_world_event("caravan_ambushed", "green_valley", {"caravan_id": "test-01"}), "accepts caravan_ambushed")
	var after_ambush: Dictionary = simulation.get_region_snapshot("green_valley")
	_check(is_equal_approx(float(after_ambush["threat_level"]), 0.15), "ambush raises threat")
	_check(is_equal_approx(float(after_ambush["trade_pressure"]), 0.10), "ambush raises trade pressure")
	_check(is_equal_approx(float(after_ambush["security_level"]), 0.90), "ambush lowers security")
	_check(int(after_ambush["revision"]) == 1, "accepted event increments revision")
	_check(simulation.apply_world_event("bandit_camp_cleared", "green_valley"), "accepts bandit_camp_cleared")
	var after_camp: Dictionary = simulation.get_region_snapshot("green_valley")
	_check(is_equal_approx(float(after_camp["threat_level"]), 0.0), "clearing camp clamps threat at zero")
	_check(is_equal_approx(float(after_camp["security_level"]), 1.0), "clearing camp clamps security at one")
	_check(int(after_camp["revision"]) == 2, "second accepted event increments revision")
	var before_invalid: Dictionary = after_camp.duplicate(true)
	_check(not simulation.apply_world_event("unknown_event", "green_valley"), "rejects an unknown event type")
	_check(not simulation.apply_world_event("caravan_arrived", "missing_region"), "rejects an event for an unknown region")
	_check(simulation.get_region_snapshot("green_valley") == before_invalid, "rejected events leave region state unchanged")
	_check(simulation.apply_world_event("caravan_arrived", "green_valley"), "accepts caravan_arrived")
	var final_snapshot: Dictionary = simulation.get_region_snapshot("green_valley")
	_check(is_equal_approx(float(final_snapshot["trade_pressure"]), 0.0), "arrival reduces trade pressure")
	_check(int(final_snapshot["revision"]) == 3, "third accepted event increments revision")
	_check(changed_signal_count == 3, "one region-changed signal emitted per accepted event")
	_check(last_changed_region == "green_valley", "signal identifies the changed region")
	if failures == 0:
		print("PASS: world simulation tests completed successfully.")
		quit(0)
	else:
		push_error("FAIL: %d world simulation test(s) failed." % failures)
		quit(1)


func _check(condition: bool, description: String) -> void:
	if condition:
		print("PASS: ", description)
	else:
		failures += 1
		push_error("FAIL: " + description)


func _on_region_state_changed(region_id: String, _snapshot: Dictionary) -> void:
	changed_signal_count += 1
	last_changed_region = region_id
