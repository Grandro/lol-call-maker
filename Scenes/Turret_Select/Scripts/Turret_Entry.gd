extends TextureButton
class_name TurretSelectTurretEntry

signal active_changed(p_active: bool)

var _a_active: bool = false

func _ready() -> void:
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)
	pressed.connect(_on_pressed)

func set_active(p_active: bool) -> void:
	_a_active = p_active
	if p_active:
		set_material(null)
	else:
		var grayscale_shader: ShaderMaterial = Global.get_grayscale_shader()
		set_material(grayscale_shader)
	
	active_changed.emit(p_active)

func _on_mouse_entered() -> void:
	if _a_active:
		return
	set_material(null)

func _on_mouse_exited() -> void:
	if _a_active:
		return
	var grayscale_shader: ShaderMaterial = Global.get_grayscale_shader()
	set_material(grayscale_shader)

func _on_pressed() -> void:
	set_active(!_a_active)
