extends Control
class_name CallEditorCallMenuSummSpellsSummSpellSelect

signal summ_spell_selected(p_key: String, p_texture: Texture)

var _a_Entry_Scene: PackedScene = preload("res://Scenes/Call_Editor/Entry/Entry.tscn")

@onready var _a_Search: LineEdit = get_node("HBox/HBox/Search")
@onready var _a_Return: Button = get_node("HBox/Return")
@onready var _a_Summ_Spells: GridContainer = get_node("Scroll/Summ_Spells")
@onready var _a_Info: Popup = get_node("Info")
@onready var _a_Info_Name: Label = get_node("Info/Panel/VBox/Name")
@onready var _a_Info_Desc: Label = get_node("Info/Panel/VBox/Desc")
@onready var _a_Info_Select: Button = get_node("Info/Panel/VBox/Select")

var _a_call_set: Dictionary = {}

var _a_summ_spells_instantiated: bool = false
var _a_excluded: Array[String]
var _a_key: String = ""
var _a_texture: Texture = null

func _ready() -> void:
	_a_Search.text_changed.connect(_on_Search_text_changed)
	_a_Return.pressed.connect(_on_Return_pressed)
	_a_Info_Select.pressed.connect(_on_Info_Select_pressed)
	
	_a_Info.hide()

func open(p_excluded: Array[String] = []) -> void:
	_a_excluded = p_excluded
	
	if !_a_summ_spells_instantiated:
		_instantiate_summ_spells()
	
	_a_Search.set_text("")
	_update_summ_spell_list()
	show()

func close() -> void:
	hide()
	_a_Info.hide()

func _instantiate_summ_spells() -> void:
	var locale: String = TranslationServer.get_locale()
	var summ_spell_data: Dictionary = Cache_Handler.get_summ_spell_data(locale)
	
	_instantiate_none_summ_spell()
	
	for data_key: String in summ_spell_data["data"]:
		var data: Dictionary = summ_spell_data["data"][data_key]
		var key: String = summ_spell_data["data"][data_key]["id"]
		var summ_spell_name: String = data["name"]
		var instance: CallEditorEntry = _a_Entry_Scene.instantiate()
		instance.pressed.connect(_on_Entry_pressed.bind(data, instance))
		instance.set_name(summ_spell_name)
		instance.set_key(key)
		instance.set_data_key(data_key)
		instance.set_name_(summ_spell_name)
		Cache_Handler.get_summ_spell_icon(data_key, _CB_Cache_Handler_Summ_Spell_Icon.bind(instance))
		
		_a_Summ_Spells.add_child(instance)
	
	_a_summ_spells_instantiated = true

func _update_summ_spell_list(p_text: String = "") -> void:
	for i: int in range(1, _a_Summ_Spells.get_child_count()):
		var locale: String = TranslationServer.get_locale()
		var summ_spell_data: Dictionary = Cache_Handler.get_summ_spell_data(locale)
		var instance: CallEditorEntry = _a_Summ_Spells.get_child(i)
		var key: String = instance.get_key()
		var data_key: String = instance.get_data_key()
		instance.hide()
		
		var data: Dictionary = summ_spell_data["data"][data_key]
		var mode_id: String = _a_call_set["Mode"]["ID"]
		if !data["modes"].has(mode_id):
			continue
		
		if _a_excluded.has(key):
			continue
		
		var item_name: String = instance.get_name_()
		if !(p_text in item_name) && !p_text.is_empty():
			continue
		
		instance.show()

func _instantiate_none_summ_spell() -> void:
	var data: Dictionary = {}
	data["name"] = "None"
	data["description"] = ""
	
	var instance: CallEditorEntry = _a_Entry_Scene.instantiate()
	instance.pressed.connect(_on_Entry_pressed.bind(data, instance))
	instance.set_name("None")
	instance.set_key("-1")
	instance.set_data_key("SummonerNone")
	Cache_Handler.get_summ_spell_icon("-1", _CB_Cache_Handler_Summ_Spell_Icon.bind(instance))
	
	_a_Summ_Spells.add_child(instance)

func set_call_set(p_call_set: Dictionary) -> void:
	_a_call_set = p_call_set

func _on_Search_text_changed(p_text: String) -> void:
	_update_summ_spell_list(p_text)

func _on_Return_pressed() -> void:
	close()

func _on_Info_Select_pressed() -> void:
	close()
	summ_spell_selected.emit(_a_key, _a_texture)

func _on_Entry_pressed(p_data: Dictionary, p_entry: CallEditorEntry) -> void:
	_a_Info_Name.set_text(p_data["name"])
	_a_Info_Desc.set_text(p_data["description"])
	
	_a_key = p_entry.get_key()
	_a_texture = p_entry.get_texture_normal()
	
	_a_Info.popup_centered(Vector2(400, 588))

func _CB_Cache_Handler_Summ_Spell_Icon(p_texture: Texture, p_instance: CallEditorEntry) -> void:
	p_instance.set_texture_normal(p_texture)
