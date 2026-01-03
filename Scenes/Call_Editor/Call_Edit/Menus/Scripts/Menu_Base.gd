extends Control
class_name CallEditorCallEditMenuBase

signal closed()

var _a_entry_data: Dictionary

func open(p_entry_data: Dictionary, _p_call_set: Dictionary) -> void:
	_a_entry_data = p_entry_data
	show()

func close() -> void:
	hide()
	closed.emit()

func _get_call_set_locales(p_call_set: Dictionary) -> Array[String]:
	var locales: Array[String] = []
	if p_call_set["Localization"].has("Table"):
		var ID: String = p_call_set["Localization"]["Table"][0].keys()[0]
		locales.assign(p_call_set["Localization"]["Table"][0][ID].keys())
	
	return locales
