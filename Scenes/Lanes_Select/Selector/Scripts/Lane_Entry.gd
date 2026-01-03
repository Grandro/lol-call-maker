extends Button
class_name LanesSelectSelectorLaneEntry

var _a_lane: String

func set_lane(p_lane: String) -> void:
	_a_lane = p_lane

func get_lane() -> String:
	return _a_lane
