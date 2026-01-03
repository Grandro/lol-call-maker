extends HBoxContainer
class_name MainLobbyTypeEntry

signal active_toggled()

@onready var _a_Active: CheckBox = get_node("Active")
@onready var _a_Value: Label = get_node("Value")

var _a_type: String

func _ready():
	_a_Active.toggled.connect(_on_Active_toggled)

func set_active(p_active: bool) -> void:
	_a_Active.set_pressed_no_signal(p_active)

func is_active() -> bool:
	return _a_Active.is_pressed()

func set_type(p_type: String) -> void:
	_a_type = p_type
	_a_Value.set_text(p_type)

func get_type() -> String:
	return _a_type

func _on_Active_toggled(_p_toggled: bool) -> void:
	active_toggled.emit()
