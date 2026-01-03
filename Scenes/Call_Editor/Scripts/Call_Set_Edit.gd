extends MarginContainer
class_name CallEditorCallSetEdit

signal return_pressed()
signal new_pressed()
signal loaded(p_call_set: Dictionary)

@onready var _a_Return: Button = get_node("VBox/Return")
@onready var _a_New: Button = get_node("VBox/HBox/New")
@onready var _a_Edit: Button = get_node("VBox/HBox/Edit")
@onready var _a_Select_File: FileDialog = get_node("Select_File")

func _ready() -> void:
	_a_Return.pressed.connect(_on_Return_pressed)
	_a_New.pressed.connect(_on_New_pressed)
	_a_Edit.pressed.connect(_on_Edit_pressed)
	_a_Select_File.file_selected.connect(_on_Select_File_file_selected)

func open(p_show_return: bool) -> void:
	_a_Return.set_visible(p_show_return)
	show()

func close() -> void:
	_a_Return.hide()
	hide()

func _on_Return_pressed() -> void:
	return_pressed.emit()

func _on_New_pressed() -> void:
	new_pressed.emit()

func _on_Edit_pressed() -> void:
	var sets_path: String = Global.get_sets_path()
	_a_Select_File.set_current_dir(sets_path)
	_a_Select_File.popup_centered(Vector2(480, 660))

func _on_Select_File_file_selected(p_path: String) -> void:
	var call_set: Variant = Data_Parser.load_json_data(p_path)
	if call_set == null:
		var error_text: String = tr("CALL_EDITOR_EDIT_UNOPENABLE")
		Messages.show_info(error_text)
		return
	
	loaded.emit(call_set)
