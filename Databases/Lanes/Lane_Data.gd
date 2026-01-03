extends Resource
class_name LaneData

@export var _e_name: String = ""
@export var _e_tags: Array[String] = []
@export var _e_selectable: bool = true

func get_name_() -> String:
	return _e_name

func get_tags() -> Array[String]:
	return _e_tags

func get_selectable() -> bool:
	return _e_selectable
