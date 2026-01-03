extends CenterContainer
class_name CallEditorCallMenuRunesDotEntry

@onready var _a_Anims: AnimationPlayer = get_node("Anims")

var _a_pressed: bool = false

func set_pressed(p_pressed: bool) -> void:
	if _a_pressed == p_pressed:
		return
	
	if p_pressed:
		_a_Anims.play("Fade_In")
	else:
		_a_Anims.play("Fade_Out")
	
	_a_pressed = p_pressed

func is_pressed() -> bool:
	return _a_pressed
