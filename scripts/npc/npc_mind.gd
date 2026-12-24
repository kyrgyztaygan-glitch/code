extends Node
class_name NPCMind
## Minimal decision foundation. The authoritative simulation supplies only
## observations and candidate actions available to this NPC.
## Do not query omniscient world state from this class.

@export var profile: NPCProfile
var current_emotions: Dictionary = {
	"mood": 0.0,
	"stress": 0.0,
	"fear": 0.0,
	"anger": 0.0,
	"joy": 0.0
}
var active_goals: Array[Dictionary] = []


func set_emotion(emotion: StringName, value: float) -> void:
	current_emotions[emotion] = clampf(value, -1.0, 1.0)


## Each candidate may contain:
## { "id": StringName, "base_utility": float,
##   "goal_weights": Dictionary, "risk": float, "social_cost": float }
## context is a bounded package of facts/observations available to this NPC.
func choose_action(
	candidates: Array[Dictionary],
	context: Dictionary
) -> Dictionary:
	if candidates.is_empty():
		return {}

	var best_action: Dictionary = {}
	var best_score := -INF

	for candidate in candidates:
		var score := float(candidate.get("base_utility", 0.0))
		var goal_weights: Dictionary = candidate.get("goal_weights", {})

		for goal_id in goal_weights:
			var goal_strength := _get_goal_strength(StringName(goal_id))
			score += float(goal_weights[goal_id]) * goal_strength

		score -= float(candidate.get("risk", 0.0)) * _risk_tolerance()
		score -= float(candidate.get("social_cost", 0.0)) * _social_cost_sensitivity()
		score += _context_adjustment(candidate, context)

		if score > best_score:
			best_score = score
			best_action = candidate.duplicate(true)
			best_action["decision_score"] = score

	return best_action


func _get_goal_strength(goal_id: StringName) -> float:
	for goal in active_goals:
		if StringName(goal.get("id", "")) == goal_id:
			return clampf(float(goal.get("priority", 0.0)), 0.0, 1.0)
	return 0.0


func _risk_tolerance() -> float:
	if profile == null:
		return 0.5
	# Higher emotional stability is not the same as bravery; this is only
	# a conservative prototype modifier. Dedicated risk traits may be added.
	return clampf(1.0 - profile.emotional_stability * 0.25, 0.5, 1.0)


func _social_cost_sensitivity() -> float:
	if profile == null:
		return 0.5
	return clampf(profile.agreeableness, 0.0, 1.0)


func _context_adjustment(candidate: Dictionary, context: Dictionary) -> float:
	# The context must be assembled by the perception/knowledge layer.
	# Candidate-specific adjustments can be supplied without exposing world state.
	var adjustments: Dictionary = context.get("candidate_adjustments", {})
	var action_id: StringName = StringName(candidate.get("id", ""))
	return float(adjustments.get(action_id, 0.0))
