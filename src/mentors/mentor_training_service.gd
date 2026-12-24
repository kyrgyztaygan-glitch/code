class_name MentorTrainingService
extends RefCounted
## Data-driven access checks for the mentor-training prototype.
## Cultural origin may provide context, but never permanently locks a skill by race.
## All numeric thresholds are prototype data and are not final game balance.


static func evaluate_access(
	mentor: Dictionary,
	player: Dictionary,
	region_snapshot: Dictionary
) -> Dictionary:
	if mentor.is_empty() or not mentor.has("mentor_id") or not mentor.has("teaches_skill_id"):
		return _result(false, "invalid_mentor")

	var max_threat := float(mentor.get("max_region_threat", 1.0))
	var current_threat := float(region_snapshot.get("threat_level", 0.0))
	if current_threat > max_threat:
		return _result(false, "regional_threat")

	var home_culture_id := str(mentor.get("home_culture_id", ""))
	var player_culture_id := str(player.get("culture_id", ""))
	if not home_culture_id.is_empty() and player_culture_id == home_culture_id:
		return {
			"allowed": true,
			"reason": "home_culture",
			"training_context": "native",
			"skill_id": str(mentor.get("teaches_skill_id", ""))
		}

	var required_reputation := int(mentor.get("outsider_min_reputation", 0))
	var current_reputation := int(player.get("regional_reputation", 0))
	if current_reputation < required_reputation:
		return _result(false, "insufficient_reputation")

	var required_quest := str(mentor.get("outsider_required_quest", ""))
	if not required_quest.is_empty():
		var completed_quests: Array = player.get("completed_quests", [])
		if not completed_quests.has(required_quest):
			return _result(false, "prerequisite_quest")

	return {
		"allowed": true,
		"reason": "cross_cultural_requirements_met",
		"training_context": "cross_cultural",
		"skill_id": str(mentor.get("teaches_skill_id", ""))
	}


static func _result(allowed: bool, reason: String) -> Dictionary:
	return {
		"allowed": allowed,
		"reason": reason,
		"training_context": "unavailable",
		"skill_id": ""
	}
