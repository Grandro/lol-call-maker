extends Control
class_name CallEditorCallEdit

signal closed()
signal menu_types_entry_deleted(p_type: String)
signal menu_types_entry_text_changed(p_old_text: String, p_text: String)

const _a_MENUS: Array[String] = ["Name", "Desc", "Lanes", "Time", "Audio", "Types", "Items",
								 "Champs", "Summ_Spells", "Abilities", "Champ_Stats", "Runes",
								 "Events", "Score", "Misc"]
const _a_MENU_PATH: String = "res://Scenes/Call_Editor/Call_Edit/Menus/%s/%s.tscn"
const _a_MENU_TEXT: String = "CALL_EDITOR_CALL_EDIT_%s"

var _a_Menu_Button_Scene: PackedScene = preload("res://Scenes/Call_Editor/Call_Edit/Menu_Button.tscn")

@onready var _a_Return: Button = get_node("HSplit/VBox/Return")
@onready var _a_Menu_Buttons: VBoxContainer = get_node("HSplit/VBox/Options/Menu_Buttons")
@onready var _a_Menu: MarginContainer = get_node("HSplit/Panel/Menu")

var _a_call_entry: CallEditorSettingsMenuCallsEntry
var _a_call_set: Dictionary

var _a_menu_buttons: Dictionary[String, CallEditorCallEditMenuButton] = {}
var _a_menus: Dictionary[String, CallEditorCallEditMenuBase] = {}
var _a_menu: CallEditorCallEditMenuBase = null

func _ready() -> void:
	_a_Return.pressed.connect(_on_Return_pressed)

	_instantiate_menus()
	hide()

func open(p_call_entry: CallEditorSettingsMenuCallsEntry, p_call_set: Dictionary) -> void:
	_a_call_entry = p_call_entry
	_a_call_set = p_call_set
	
	if _a_menu == null:
		_a_menu = _a_menus["Name"]
	_open_menu(_a_menu)

	show()

func _instantiate_menus() -> void:
	for menu_name: String in _a_MENUS:
		var menu_button_instance: CallEditorCallEditMenuButton = _a_Menu_Button_Scene.instantiate()
		var menu_button_text: String = tr(_a_MENU_TEXT % menu_name.to_upper())
		var menu_scene: PackedScene = load(_a_MENU_PATH % [menu_name, menu_name])
		var menu_instance: CallEditorCallEditMenuBase = menu_scene.instantiate()
		menu_button_instance.pressed.connect(_on_Menu_Button_pressed.bind(menu_instance))
		menu_button_instance.set_name(menu_name)
		menu_button_instance.set_text.call_deferred(menu_button_text)
		menu_button_instance.set_state.call_deferred("None")
		
		if menu_name == "Types":
			menu_instance.entry_deleted.connect(_on_Menu_Types_entry_deleted)
			menu_instance.entry_text_changed.connect(_on_Menu_Types_entry_text_changed)
		menu_instance.hide()
		
		_a_menu_buttons[menu_name] = menu_button_instance
		_a_menus[menu_name] = menu_instance
		_a_Menu_Buttons.add_child(menu_button_instance)
		_a_Menu.add_child(menu_instance)

func _open_menu(p_instance: CallEditorCallEditMenuBase) -> void:
	_close_menu()
	var entry_data: Dictionary = _a_call_entry.get_data()
	
	p_instance.open(entry_data, _a_call_set)
	_a_menu = p_instance

func _close_menu() -> void:
	if _a_menu != null:
		_a_menu.close()
		_a_menu = null

func _on_Return_pressed() -> void:
	_close_menu()
	hide()

	closed.emit(_a_call_entry)

func _on_Menu_Button_pressed(p_instance: CallEditorCallEditMenuBase) -> void:
	if p_instance == _a_menu:
		return
	_open_menu(p_instance)

func _on_Menu_Types_entry_deleted(p_type: String) -> void:
	menu_types_entry_deleted.emit(p_type)

func _on_Menu_Types_entry_text_changed(p_old_text: String, p_text: String) -> void:
	menu_types_entry_text_changed.emit(p_old_text, p_text)
