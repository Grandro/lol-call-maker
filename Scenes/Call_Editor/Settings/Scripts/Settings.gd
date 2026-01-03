extends MarginContainer
class_name CallEditorSettings

signal load_pressed()
signal save_pressed()
signal menu_opened()
signal menu_closed()
signal menu_calls_entry_pressed(p_entry: CallEditorSettingsMenuCallsEntry)

const _a_MENU_LOCALE_KEY: String = "CALL_EDITOR_MENU_%s"

var _a_Menu_Button_Scene: PackedScene = preload("res://Scenes/Call_Editor/Settings/Menu_Button.tscn")

@onready var _a_Load: Button = get_node("VBox/Options/Load")
@onready var _a_Save: Button = get_node("VBox/Options/Save")
@onready var _a_Menu_Selection: ScrollContainer = get_node("Menu_Selection")
@onready var _a_Menu_Selection_VBox: VBoxContainer = get_node("Menu_Selection/VBox")
@onready var _a_Menus: MarginContainer = get_node("VBox/Menus")
@onready var _a_Menu_General: CallEditorSettingsMenuGeneral = get_node("VBox/Menus/General")
@onready var _a_Menu_Calls: CallEditorSettingsMenuCalls = get_node("VBox/Menus/Calls")
@onready var _a_Menu_Types: CallEditorTypesEditor = get_node("VBox/Menus/Types")
@onready var _a_Menu_Localization: CallEditorSettingsMenuLocalization = get_node("VBox/Menus/Localization")

var _a_call_set: Dictionary

func _ready() -> void:
	_a_Load.pressed.connect(_on_Load_pressed)
	_a_Save.pressed.connect(_on_Save_pressed)
	_a_Menu_General.closed.connect(_on_Menu_General_closed)
	_a_Menu_Calls.entry_pressed.connect(_on_Menu_Calls_entry_pressed)
	_a_Menu_Calls.closed.connect(_on_Menu_closed)
	_a_Menu_Types.closed.connect(_on_Menu_closed)
	_a_Menu_Types.entry_deleted.connect(_on_Menu_Types_entry_deleted)
	_a_Menu_Types.entry_text_changed.connect(_on_Menu_Types_entry_text_changed)
	_a_Menu_Types.entry_deleted.connect(_a_Menu_Calls._on_Menu_Types_entry_deleted)
	_a_Menu_Types.entry_text_changed.connect(_a_Menu_Calls._on_Menu_Types_entry_text_changed)
	_a_Menu_Localization.closed.connect(_on_Menu_Localization_closed)
	
	_create_menu_selection()

func _create_menu_selection() -> void:
	for child: Button in _a_Menu_Selection_VBox.get_children():
		child.queue_free()
	
	for menu_instance: Control in _a_Menus.get_children():
		var menu_name: String = menu_instance.get_name()
		var instance: Button = _a_Menu_Button_Scene.instantiate()
		instance.pressed.connect(_on_Menu_Button_pressed.bind(menu_instance))
		instance.set_name(menu_name)
		instance.set_text(tr(_a_MENU_LOCALE_KEY % menu_name.to_upper()))
		
		_a_Menu_Selection_VBox.add_child(instance)

func set_call_set(p_call_set: Dictionary) -> void:
	_a_call_set = p_call_set
	
	var map_idx: int = max(0, p_call_set["Map"]["Idx"])
	var mode_idx: int = max(0, p_call_set["Mode"]["Idx"])
	_a_Menu_General.update_maps(map_idx, mode_idx)
	_a_Menu_Calls.instantiate_entries(p_call_set["Calls"])

func get_calls_data() -> Array[Dictionary]:
	return _a_Menu_Calls.get_data()

func _on_Load_pressed():
	load_pressed.emit()

func _on_Save_pressed():
	save_pressed.emit()

func _on_Menu_General_closed(p_map_idx: int, p_map_ID: String, p_mode_idx: int, p_mode_ID: String,
							 p_allowed_lanes: Dictionary[String, int]) -> void:
	_a_call_set["Map"]["Idx"] = p_map_idx
	_a_call_set["Map"]["ID"] = p_map_ID
	_a_call_set["Mode"]["Idx"] = p_mode_idx
	_a_call_set["Mode"]["ID"] = p_mode_ID
	_a_call_set["Allowed_Lanes"] = p_allowed_lanes
	
	_on_Menu_closed()

func _on_Menu_Calls_entry_pressed(p_entry: CallEditorSettingsMenuCallsEntry) -> void:
	menu_calls_entry_pressed.emit(p_entry)

func _on_Menu_closed() -> void:
	_a_Load.show()
	_a_Save.show()
	_a_Menu_Selection.show()
	
	menu_closed.emit()

func _on_Menu_Types_entry_deleted(p_type: String) -> void:
	if !p_type.is_empty():
		_a_call_set["Types"].erase(p_type)

func _on_Menu_Types_entry_text_changed(p_last_text: String, p_text: String) -> void:
	if !p_last_text.is_empty():
		_a_call_set["Types"].erase(p_last_text)
	if !p_text.is_empty():
		_a_call_set["Types"].push_back(p_text)

func _on_Menu_Localization_closed(p_table, p_locales, p_rows, p_columns) -> void:
	_a_call_set["Localization"]["Table"] = p_table
	_a_call_set["Localization"]["Locales"] = p_locales
	_a_call_set["Localization"]["Rows"] = p_rows
	_a_call_set["Localization"]["Columns"] = p_columns
	
	_on_Menu_closed()

func _on_Menu_Button_pressed(p_menu_instance: Control) -> void:
	_a_Menu_Selection.hide()
	_a_Load.hide()
	_a_Save.hide()
	
	match p_menu_instance:
		_a_Menu_Calls:
			var data: Dictionary = _a_call_set["Localization"]
			var localization: Dictionary = {}
			if data.has("Table"):
				for args: Dictionary in data["Table"]:
					var key: String = args.keys()[0]
					localization[key] = args[key]
			p_menu_instance.open(localization)
		
		_a_Menu_Types:
			var types: Array[String]; types.assign(_a_call_set["Types"])
			p_menu_instance.open(types)
		
		_a_Menu_Localization:
			p_menu_instance.open(_a_call_set["Localization"])
		
		_:
			p_menu_instance.open()
	
	menu_opened.emit()
