extends Resource
class_name MapData

@export var _e_name: String = ""
@export var _e_modes: Dictionary[String, MapModeData] = {}
@export var _e_file_name: String = ""

func get_name_() -> String:
	return _e_name

func get_modes() -> Dictionary[String, MapModeData]:
	return _e_modes

func get_mode(p_mode: String) -> MapModeData:
	return _e_modes[p_mode]

func get_file_name() -> String:
	return _e_file_name
