extends TextureButton
class_name CallEditorCallMenuRunesRuneEntry

const _a_BASE_COLOR: Color = Color(0.8, 0.8, 0.8)
const _a_HOVER_COLOR: Color = Color(1.0, 1.0, 1.0)

var _a_y: int
var _a_id: int

func _ready() -> void:
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)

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

func set_id(p_id: int) -> void:
	_a_id = p_id

func get_id() -> int:
	return _a_id

func _on_mouse_entered() -> void:
	set_self_modulate(_a_HOVER_COLOR)

func _on_mouse_exited() -> void:
	set_self_modulate(_a_BASE_COLOR)
