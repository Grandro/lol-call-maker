extends Resource
class_name EventData

@export var _e_loc_id: String = ""
@export var _e_name: String = ""
@export var _e_keys: Array[String] = []

func get_loc_id() -> String:
    return _e_loc_id

func get_name_() -> String:
    return _e_name

func get_keys() -> Array[String]:
    return _e_keys