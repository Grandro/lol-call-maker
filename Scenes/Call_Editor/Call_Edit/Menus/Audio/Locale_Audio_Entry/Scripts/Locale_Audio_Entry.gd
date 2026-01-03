extends Node
class_name CallEditorCallMenuAudioLocaleAudioEntry

var _a_Entry_Scene: PackedScene = preload("res://Scenes/Call_Editor/Call_Edit/Menus/Audio/Locale_Audio_Entry/Entry.tscn")

@export var _e_heading_loc_id: String = ""

@onready var _a_Heading: Label = get_node("Heading")
@onready var _a_ID_Select: IDSelect = get_node("ID_Select")
@onready var _a_Entries: TabContainer = get_node("Entries")

var _a_entries: Dictionary[String, CallEditorCallMenuAudioLocaleAudioEntryEntry] = {} # Match locale to instance

func _ready() -> void:
	_a_Heading.set_text(tr(_e_heading_loc_id))

func _clear_entries() -> void:
	_a_entries.clear()
	for child: CallEditorCallMenuAudioLocaleAudioEntryEntry in _a_Entries.get_children():
		_a_Entries.remove_child(child)
		child.queue_free()

func set_data_init(p_call_set: Dictionary, p_locales: Array[String]) -> void:
	_clear_entries()
	_a_ID_Select.set_data_init(p_call_set)
	
	for locale: String in p_locales:
		var instance: CallEditorCallMenuAudioLocaleAudioEntryEntry = _a_Entry_Scene.instantiate()
		instance.set_name(locale)
		instance.set_data_init.call_deferred(p_call_set)
		_a_Entries.add_child(instance)
		_a_entries[locale] = instance

func set_data(p_data: Dictionary, p_call_set: Dictionary, p_locales: Array[String]) -> void:
	_clear_entries()
	_a_ID_Select.set_data(p_data["ID_Select"], p_call_set)
	
	for locale: String in p_locales:
		var instance: CallEditorCallMenuAudioLocaleAudioEntryEntry = _a_Entry_Scene.instantiate()
		instance.set_name(locale)
		instance.set_data.call_deferred(p_data["Entries"][locale], p_call_set)
		_a_Entries.add_child(instance)
		_a_entries[locale] = instance

func get_data() -> Dictionary:
	var data: Dictionary = {}
	data["ID_Select"] = _a_ID_Select.get_data()
	data["Entries"] = {}
	for locale: String in _a_entries:
		var instance: CallEditorCallMenuAudioLocaleAudioEntryEntry = _a_entries[locale]
		data["Entries"][locale] = instance.get_data()
	
	return data
