extends PanelContainer
class_name CallEditorInputName

signal valid_name_submitted(p_name: String)
signal cancel_pressed()

@onready var _a_Input: LineEdit = get_node("VBox/Input")
@onready var _a_Proceed: Button = get_node("VBox/HBox/Proceed")
@onready var _a_Cancel: Button = get_node("VBox/HBox/Cancel")

func _ready() -> void:
	_a_Proceed.pressed.connect(_on_Proceed_pressed)
	_a_Cancel.pressed.connect(_on_Cancel_pressed)

func _get_set_name_state(p_name: String) -> String:
	if !p_name.is_valid_filename():
		return "Invalid"
	
	var set_path: String = Global.get_set_path()
	var dir_path: String = set_path % p_name
	if DirAccess.dir_exists_absolute(dir_path):
		return "Taken"
	
	return "Valid"

func _on_Proceed_pressed() -> void:
	var name_: String = _a_Input.get_text()
	var state: String = _get_set_name_state(name_)
	if state == "Invalid" || state == "Taken":
		Messages.show_info(tr("CALL_EDITOR_NAME_%s" % state.to_upper()))
		return
	
	valid_name_submitted.emit(name_)

func _on_Cancel_pressed() -> void:
	cancel_pressed.emit()
