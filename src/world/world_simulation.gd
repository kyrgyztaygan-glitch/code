class_name WorldSimulation
extends Node
## Local prototype for region events.
## In multiplayer, this logic must run on the authoritative server.

signal world_event_recorded(event: Dictionary)
signal region_state_changed(region_id: String, snapshot: Dictionary)

const RegionStateScript = preload("res://src/world/region_state.gd")

var _regions: Dictionary = {}


func register_region(region_id: String) -> bool:
	var normalized_id := region_id.strip_edges()
	if normalized_id.is_empty() or _regions.has(normalized_id):
		return false
	_regions[normalized_id] = RegionStateScript.new(normalized_id)
	return true


func apply_world_event(event_type: String, region_id: String, payload: Dictionary = {}) -> bool:
	var normalized_region_id := region_id.strip_edges()
	if not _regions.has(normalized_region_id):
		return false
	var region = _regions[normalized_region_id]
	if not region.apply_event(event_type):
		return false
	var event := {
		"event_type": event_type,
		"region_id": normalized_region_id,
		"payload": payload.duplicate(true),
		"occurred_at_unix": int(Time.get_unix_time_from_system()),
		"region_revision": region.revision
	}
	world_event_recorded.emit(event)
	region_state_changed.emit(normalized_region_id, region.make_snapshot())
	return true


func get_region_snapshot(region_id: String) -> Dictionary:
	var normalized_region_id := region_id.strip_edges()
	if not _regions.has(normalized_region_id):
		return {}
	var region = _regions[normalized_region_id]
	return region.make_snapshot()
