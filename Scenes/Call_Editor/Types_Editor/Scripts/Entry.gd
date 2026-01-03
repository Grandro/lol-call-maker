extends HBoxContainer
class_name CallEditorTypesEditorEntry

signal active_pressed(p_type: String, p_pressed: bool)
signal text_changed(p_last_text: String, p_text: String)
signal delete_pressed(p_type: String)

@onready var _a_Active: CheckButton = get_node("Active")
@onready var _a_Input: LineEdit = get_node("Input")
@onready var _a_Delete: TextureButton = get_node("Delete")

var _a_last_text: String = ""

func _ready() -> void:
	_a_Active.pressed.connect(_on_Active_pressed)
	_a_Input.text_changed.connect(_on_Input_text_changed)
	_a_Delete.pressed.connect(_on_Delete_pressed)

func hide_active() -> void:
	_a_Active.hide()

func set_text(p_text: String) -> void:
	_a_Input.set_text(p_text)
	_a_Active.set_disabled(p_text.is_empty())

func set_active_pressed(p_pressed: bool) -> void:
	_a_Active.set_pressed(p_pressed)

func set_last_text(p_last_text: String) -> void:
	_a_last_text = p_last_text

func _on_Active_pressed() -> void:
	var type: String = _a_Input.get_text()
	var pressed: bool = _a_Active.is_pressed()
	active_pressed.emit(type, pressed)

func _on_Input_text_changed(p_text: String) -> void:
	_a_Active.set_disabled(p_text.is_empty())
	text_changed.emit(_a_last_text, p_text)
	
	_a_last_text = p_text

func _on_Delete_pressed() -> void:
	var type: String = _a_Input.get_text()
	delete_pressed.emit(type)
