extends Control
class_name CallEditor

@onready var _a_Return: Button = get_node("Margin/Return")
@onready var _a_Call_Set_Edit: CallEditorCallSetEdit = get_node("Margin/Call_Set_Edit")
@onready var _a_Input_Name: CallEditorInputName = get_node("Margin/Input_Name")
@onready var _a_Settings: CallEditorSettings = get_node("Margin/Settings")
@onready var _a_Call_Edit: CallEditorCallEdit = get_node("Margin/Call_Edit")

var _a_call_set: Dictionary

func _ready() -> void:
	_a_Return.pressed.connect(_on_Return_pressed)
	_a_Call_Set_Edit.return_pressed.connect(_on_Call_Set_Edit_return_pressed)
	_a_Call_Set_Edit.new_pressed.connect(_on_Call_Set_Edit_new_pressed)
	_a_Call_Set_Edit.loaded.connect(_on_Call_Set_Edit_loaded)
	_a_Input_Name.valid_name_submitted.connect(_on_Input_Name_valid_name_submitted)
	_a_Input_Name.cancel_pressed.connect(_on_Input_Name_cancel_pressed)
	_a_Settings.load_pressed.connect(_on_Settings_load_pressed)
	_a_Settings.save_pressed.connect(_on_Settings_save_pressed)
	_a_Settings.menu_opened.connect(_on_Settings_menu_opened)
	_a_Settings.menu_closed.connect(_on_Settings_menu_closed)
	_a_Settings.menu_calls_entry_pressed.connect(_on_Settings_menu_calls_entry_pressed)
	_a_Call_Edit.closed.connect(_on_Call_Edit_closed)
	
	_a_Call_Set_Edit.open(false)
	_a_Return.show()
	_a_Settings.hide()

func _init_call_set(p_name: String) -> void:
	_a_call_set = _get_init_call_set(p_name)
	_a_Settings.set_call_set(_a_call_set)
	_init_call_set_dirs()
	_save_call_set()

func _init_call_set_dirs() -> void:
	var call_set_path: String = Global.get_set_path()
	var dir_path: String = call_set_path % _a_call_set["Name"]
	var audio_dir_path: String = "%sAudio" % dir_path
	DirAccess.make_dir_recursive_absolute(audio_dir_path)

func _save_call_set() -> void:
	var call_set_path: String = Global.get_set_path()
	var dir_path: String = call_set_path % _a_call_set["Name"]
	var path: String = "%s/Data.json" % dir_path
	Data_Parser.write_json_data(path, _a_call_set)

func _get_init_call_set(p_name: String) -> Dictionary:
	var call_set: Dictionary = {}
	call_set["Name"] = p_name
	call_set["Allowed_Lanes"] = {}
	call_set["Allowed_Lanes"]["Top"] = 1
	call_set["Allowed_Lanes"]["Jungle"] = 1
	call_set["Allowed_Lanes"]["Middle"] = 1
	call_set["Allowed_Lanes"]["Bottom"] = 1
	call_set["Allowed_Lanes"]["Utility"] = 1
	call_set["Map"] = {}
	call_set["Map"]["Idx"] = 0
	call_set["Map"]["ID"] = "11"
	call_set["Mode"] = {}
	call_set["Mode"]["Idx"] = 0
	call_set["Mode"]["ID"] = "CLASSIC"
	call_set["Types"] = []
	call_set["Calls"] = []
	call_set["Localization"] = {}

	return call_set

func _on_Return_pressed() -> void:
	var title_screen_scene: PackedScene = Global.get_title_screen_scene()
	get_tree().change_scene_to_packed(title_screen_scene)

func _on_Call_Set_Edit_return_pressed() -> void:
	_a_Call_Set_Edit.close()
	_a_Settings.show()

func _on_Call_Set_Edit_new_pressed() -> void:
	_a_Call_Set_Edit.close()
	_a_Input_Name.show()

func _on_Call_Set_Edit_loaded(p_call_set: Dictionary) -> void:
	_a_call_set = p_call_set
	_a_Settings.set_call_set(_a_call_set)
	
	_a_Call_Set_Edit.close()
	_a_Settings.show()

func _on_Input_Name_valid_name_submitted(p_name: String) -> void:
	_init_call_set(p_name)

	_a_Input_Name.hide()
	_a_Settings.show()

func _on_Input_Name_cancel_pressed() -> void:
	_a_Input_Name.hide()
	_a_Call_Set_Edit.open(true)

func _on_Settings_load_pressed() -> void:
	_a_Settings.hide()
	_a_Call_Set_Edit.open(true)

func _on_Settings_save_pressed() -> void:
	_a_call_set["Calls"] = _a_Settings.get_calls_data()
	_save_call_set()

func _on_Call_Edit_closed(p_call_entry: CallEditorSettingsMenuCallsEntry) -> void:
	p_call_entry.update_display_data()
	_a_Settings.show()

func _on_Settings_menu_opened() -> void:
	_a_Return.hide()

func _on_Settings_menu_closed() -> void:
	_a_Return.show()

func _on_Settings_menu_calls_entry_pressed(p_call_entry: CallEditorSettingsMenuCallsEntry) -> void:
	_a_Settings.hide()
	_a_Call_Edit.open(p_call_entry, _a_call_set)
