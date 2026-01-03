extends Resource
class_name MapModeData

@export var _e_allowed_lanes: Dictionary[String, int] = {}
@export var _e_file_name: String = ""

func get_allowed_lanes() -> Dictionary[String, int]:
	return _e_allowed_lanes

func get_file_name() -> String:
	return _e_file_name
