extends VBoxContainer
class_name CallEditorCallMenuEventsConditionEntryKeyEntryBase

@onready var _a_Active: CheckBox = get_node("0/Active")
@onready var _a_Select: Button = get_node("0/Select")

func _ready() -> void:
	_a_Select.pressed.connect(_on_Select_pressed)

func get_data() -> Dictionary:
	return {}

func _on_Select_pressed() -> void:
	pass
