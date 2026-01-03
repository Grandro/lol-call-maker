extends TextureButton
class_name CallEditorEntry

var _a_key: String
var _a_data_key: String
var _a_name: String
var _a_tags: Array[String]

func set_key(p_key: String) -> void:
	_a_key = p_key

func get_key() -> String:
	return _a_key

func set_data_key(p_data_key: String) -> void:
	_a_data_key = p_data_key

func get_data_key() -> String:
	return _a_data_key

func set_name_(p_name: String) -> void:
	_a_name = p_name

func get_name_() -> String:
	return _a_name

func set_tags(p_tags: Array[String]) -> void:
	_a_tags = p_tags

func get_tags() -> Array[String]:
	return _a_tags
