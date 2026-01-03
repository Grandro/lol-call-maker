extends MarginContainer
class_name CallEditorSettingsMenuLocalizationTableIdx

signal text_changed(p_text: String)
signal button_pressed()

@onready var _a_Input: LineEdit = get_node("Input")
@onready var _a_Select_Locale: VBoxContainer = get_node("Select_Locale")
@onready var _a_Select_Locale_Button: Button = get_node("Select_Locale/Button")
@onready var _a_Text: Label = get_node("Select_Locale/Text")
@onready var _a_Top_Left: MarginContainer = get_node("Top_Left")

var _a_x: int
var _a_y: int
var _a_locale: String

func _ready() -> void:
	_a_Input.text_changed.connect(_on_Input_text_changed)
	_a_Select_Locale_Button.pressed.connect(_on_Select_Locale_Button_pressed)
	
	_a_Input.hide()
	_a_Select_Locale.hide()
	_a_Top_Left.hide()

func set_mode(p_mode: String) -> void:
	match p_mode:
		"Input":
			_a_Input.show()
			_a_Select_Locale.hide()
			_a_Top_Left.hide()
		"Select_Locale":
			_a_Input.hide()
			_a_Select_Locale.show()
			_a_Top_Left.hide()
		"Top_Left":
			_a_Input.hide()
			_a_Select_Locale.hide()
			_a_Top_Left.show()

func set_text(p_text: String) -> void:
	_a_Input.set_text(p_text)

func get_text() -> String:
	return _a_Input.get_text()

func set_x(p_x: int) -> void:
	_a_x = p_x

func get_x() -> int:
	return _a_x

func set_y(p_y: int) -> void:
	_a_y = p_y

func get_y() -> int:
	return _a_y

func set_locale(p_locale: String) -> void:
	_a_locale = p_locale
	_a_Text.set_text(p_locale)

func get_locale() -> String:
	return _a_locale

func _on_Select_Locale_Button_pressed() -> void:
	button_pressed.emit()

func _on_Input_text_changed(p_text: String) -> void:
	text_changed.emit(p_text)
