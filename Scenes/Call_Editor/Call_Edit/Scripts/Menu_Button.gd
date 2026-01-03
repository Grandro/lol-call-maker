extends HBoxContainer
class_name CallEditorCallEditMenuButton

signal pressed()

const _a_STATE_PATH: String = "res://Scenes/Call_Editor/Sprites/State_%s.png"

@onready var _a_Button: Button = get_node("Button")
@onready var _a_State: TextureRect = get_node("State")

func _ready() -> void:
	_a_Button.pressed.connect(_on_Button_pressed)

func set_text(p_text: String) -> void:
	_a_Button.set_text(p_text)

func set_state(p_state: String) -> void:
	if p_state == "None":
		_a_State.set_mouse_filter(Control.MOUSE_FILTER_IGNORE)
		return
	
	var path: String = _a_STATE_PATH % p_state
	var texture: Texture = load(path)
	_a_State.set_texture(texture)
	_a_State.set_mouse_filter(Control.MOUSE_FILTER_STOP)

func _on_Button_pressed() -> void:
	pressed.emit()
