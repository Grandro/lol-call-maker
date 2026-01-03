extends Control
class_name TitleScreen

var _a_Main_Scene: PackedScene = preload("res://Scenes/Main/Main.tscn")
var _a_Editor_Scene: PackedScene = preload("res://Scenes/Call_Editor/Call_Editor.tscn")

@onready var _a_Buttons: HBoxContainer = get_node("Margin/Buttons")
@onready var _a_Call_Editor: Button = get_node("Margin/Buttons/Call_Editor")
@onready var _a_Join_Server: Button = get_node("Margin/Buttons/Join_Server")
@onready var _a_Info: TextureButton = get_node("Margin/HBox/Info")
@onready var _a_Locale: LocaleSelect = get_node("Margin/HBox/Locale")
@onready var _a_Info_Menu: TitleScreenInfoMenu = get_node("Info_Menu")
@onready var _a_Settings_Menu: TitleScreenSettingsMenu = get_node("Settings_Menu")
@onready var _a_Settings: TextureButton = get_node("Settings")

func _ready() -> void:
	_a_Call_Editor.pressed.connect(_on_Call_Editor_pressed)
	_a_Join_Server.pressed.connect(_on_Join_Server_pressed)
	_a_Info.pressed.connect(_on_Info_pressed)
	_a_Locale.locale_selected.connect(_on_Locale_locale_selected)
	_a_Settings.pressed.connect(_on_Settings_pressed)
	Global.prep_finished.connect(_on_Global_Prep_finished)
	
	if Global.get_prep_finished():
		_on_Global_Prep_finished()
	else:
		_a_Buttons.hide()

func _on_Join_Server_pressed() -> void:
	get_tree().change_scene_to_packed(_a_Main_Scene)

func _on_Call_Editor_pressed() -> void:
	get_tree().change_scene_to_packed(_a_Editor_Scene)

func _on_Settings_pressed() -> void:
	if _a_Settings_Menu.is_visible():
		_a_Settings_Menu.close()
	else:
		_a_Settings_Menu.open()

func _on_Info_pressed() -> void:
	if _a_Info_Menu.is_visible():
		_a_Info_Menu.close()
	else:
		_a_Info_Menu.open()

func _on_Locale_locale_selected(p_locale: String) -> void:
	TranslationServer.set_locale(p_locale)
	_a_Locale.set_default_locale(p_locale)

func _on_Global_Prep_finished() -> void:
	var curr_league_locale: String = Global.get_league_locale_from_os_locale()
	var league_locales: Array[String] = Global.get_league_locales()
	TranslationServer.set_locale(curr_league_locale)
	_a_Locale.set_default_locale(curr_league_locale)
	_a_Locale.update_options(league_locales)
	
	_a_Buttons.show()
