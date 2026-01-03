extends Resource
class_name ChampStatData

@export var _e_loc_id: String = ""
@export_enum("Float", "Option") var _e_type: String = "Float"
@export var _e_values: Array[String] = []

func get_loc_id() -> String:
    return _e_loc_id

func get_type() -> String:
    return _e_type

func get_values() -> Array[String]:
    return _e_values