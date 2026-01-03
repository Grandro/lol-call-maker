extends HBoxContainer
class_name CallEditorCallMenuAbilitiesActivateEntry

@onready var _a_Value: CheckButton = get_node("Value")
@onready var _a_Desc: Label = get_node("Desc")

var _a_ability: String

func set_value_pressed(p_pressed: bool) -> void:
	_a_Value.set_pressed(p_pressed)

func get_value_pressed() -> bool:
	return _a_Value.is_pressed()

func set_desc_text(p_text: String) -> void:
	_a_Desc.set_text(p_text)

func set_ability(p_ability: String) -> void:
	_a_ability = p_ability

func get_ability() -> String:
	return _a_ability
