extends SceneTree
## Headless tests for data-driven mentor access.
## Run from the repository root:
## godot --headless --path . --script res://tests/mentors/test_mentor_training.gd

const MentorTrainingServiceScript = preload("res://src/mentors/mentor_training_service.gd")
const WorldSimulationScript = preload("res://src/world/world_simulation.gd")
const CATALOG_PATH := "res://data/mentors/mentor_catalog.json"

var failures: int = 0


func _initialize() -> void:
	call_deferred("_run_tests")


func _run_tests() -> void:
	var file := FileAccess.open(CATALOG_PATH, FileAccess.READ)
	_check(file != null, "mentor catalog file opens")
	if file == null:
		_finish()
		return
	var parsed: Variant = JSON.parse_string(file.get_as_text())
	_check(parsed is Dictionary, "mentor catalog parses as a JSON object")
	if not parsed is Dictionary:
		_finish()
		return
	var mentors: Array = parsed.get("mentors", [])
	_check(mentors.size() == 2, "catalog contains two prototype mentors")
	if mentors.size() < 2:
		_finish()
		return
	var mentor_a: Dictionary = mentors[0]
	var home_player := {"culture_id": "culture_a", "regional_reputation": 0, "completed_quests": []}
	var calm_region := {"threat_level": 0.10}
	var home_result: Dictionary = MentorTrainingServiceScript.evaluate_access(mentor_a, home_player, calm_region)
	_check(bool(home_result.get("allowed", false)), "home-culture player can approach native mentor")
	_check(home_result.get("training_context", "") == "native", "native learning context is identified")
	var outsider := {"culture_id": "culture_b", "regional_reputation": 0, "completed_quests": []}
	var denied_reputation: Dictionary = MentorTrainingServiceScript.evaluate_access(mentor_a, outsider, calm_region)
	_check(not bool(denied_reputation.get("allowed", true)), "outsider without reputation is not yet admitted")
	_check(denied_reputation.get("reason", "") == "insufficient_reputation", "reputation requirement has a clear reason")
	outsider["regional_reputation"] = 30
	var denied_quest: Dictionary = MentorTrainingServiceScript.evaluate_access(mentor_a, outsider, calm_region)
	_check(not bool(denied_quest.get("allowed", true)), "outsider must complete the mentor's prerequisite")
	_check(denied_quest.get("reason", "") == "prerequisite_quest", "missing prerequisite is reported")
	outsider["completed_quests"] = ["helped_guard_patrol"]
	var cross_cultural: Dictionary = MentorTrainingServiceScript.evaluate_access(mentor_a, outsider, calm_region)
	_check(bool(cross_cultural.get("allowed", false)), "outsider can learn after meeting requirements")
	_check(cross_cultural.get("training_context", "") == "cross_cultural", "cross-cultural learning is identified")
	_check(cross_cultural.get("skill_id", "") == "defensive_stance", "mentor returns the taught skill identifier")
	var simulation = WorldSimulationScript.new()
	root.add_child(simulation)
	simulation.register_region("village_a_region")
	for index in range(5):
		simulation.apply_world_event("caravan_ambushed", "village_a_region")
	var dangerous_region: Dictionary = simulation.get_region_snapshot("village_a_region")
	var blocked_by_threat: Dictionary = MentorTrainingServiceScript.evaluate_access(mentor_a, home_player, dangerous_region)
	_check(not bool(blocked_by_threat.get("allowed", true)), "high regional threat temporarily pauses training")
	_check(blocked_by_threat.get("reason", "") == "regional_threat", "regional threat block has a clear reason")
	var invalid_mentor: Dictionary = MentorTrainingServiceScript.evaluate_access({}, home_player, calm_region)
	_check(not bool(invalid_mentor.get("allowed", true)), "invalid mentor data is rejected")
	_finish()


func _check(condition: bool, description: String) -> void:
	if condition:
		print("PASS: ", description)
	else:
		failures += 1
		push_error("FAIL: " + description)


func _finish() -> void:
	if failures == 0:
		print("PASS: mentor training tests completed successfully.")
		quit(0)
	else:
		push_error("FAIL: %d mentor training test(s) failed." % failures)
		quit(1)
