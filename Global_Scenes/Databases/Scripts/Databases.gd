extends Node

@export var _e_data: Dictionary[String, Dictionary] = {}

func get_data(p_key: String) -> Dictionary:
	return _e_data[p_key]

func get_data_entry(p_key: String, p_entry_key: String) -> Variant:
	return _e_data[p_key][p_entry_key]
