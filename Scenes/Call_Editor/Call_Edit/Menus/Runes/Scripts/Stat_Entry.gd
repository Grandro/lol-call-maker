extends CenterContainer
class_name CallEditorCallMenuRunesStatEntry

signal pressed()

const _a_BASE_COLOR: Color = Color(0.8, 0.8, 0.8)
const _a_HOVER_COLOR: Color = Color(1.0, 1.0, 1.0)

@export var _e_stat_ID: int = -1
@export var _e_stat_name: String = ""

@onready var _a_Image: TextureButton = get_node("Image")

var _a_y: int

func _ready() -> void:
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)
	_a_Image.pressed.connect(_on_Image_pressed)

func set_texture_normal(p_texture: Texture) -> void:
	_a_Image.set_texture_normal(p_texture)

func set_active(p_active: bool) -> void:
	if p_active:
		set_material(null)
	else:
		var grayscale_shader: ShaderMaterial = Global.get_grayscale_shader()
		set_material(grayscale_shader)

func set_y(p_y: int) -> void:
	_a_y = p_y

func get_y() -> int:
	return _a_y

func get_stat_ID() -> int:
	return _e_stat_ID

func get_stat_name() -> String:
	return _e_stat_name

func _on_mouse_entered() -> void:
	set_self_modulate(_a_HOVER_COLOR)

func _on_mouse_exited() -> void:
	set_self_modulate(_a_BASE_COLOR)

func _on_Image_pressed() -> void:
	pressed.emit()
