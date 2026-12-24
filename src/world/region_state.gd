class_name RegionState
extends RefCounted
## Minimal aggregate state for one world region.
## Prototype only: values and transitions are experimental, not final balance.

var region_id: String
var threat_level: float = 0.0
var trade_pressure: float = 0.0
var security_level: float = 1.0
var revision: int = 0


func _init(p_region_id: String) -> void:
	region_id = p_region_id


func apply_event(event_type: String) -> bool:
	# Returns false for unsupported events and leaves state unchanged.
	match event_type:
		"caravan_ambushed":
			threat_level += 0.15
			trade_pressure += 0.10
			security_level -= 0.10
		"bandit_camp_cleared":
			threat_level -= 0.20
			security_level += 0.15
		"caravan_arrived":
			trade_pressure -= 0.10
		_:
			return false
	threat_level = clampf(threat_level, 0.0, 1.0)
	trade_pressure = clampf(trade_pressure, 0.0, 1.0)
	security_level = clampf(security_level, 0.0, 1.0)
	revision += 1
	return true


func make_snapshot() -> Dictionary:
	return {
		"region_id": region_id,
		"threat_level": threat_level,
		"trade_pressure": trade_pressure,
		"security_level": security_level,
		"revision": revision
	}
