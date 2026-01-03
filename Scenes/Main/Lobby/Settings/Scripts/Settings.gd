extends Control
class_name MainSettings

signal data_updated(p_type: String, p_args: Variant)

const _a_LEAGUE_LOCALE_LOC_ID: String = "LOCALE_%s"
const _a_SET_DATA_PATH: String = "user://Call_Sets/%s/Data.json"

var _a_Type_Entry_Scene: PackedScene = preload("res://Scenes/Main/Lobby/Type_Entry.tscn")

@onready var _a_Open: TextureButton = get_node("Open")
@onready var _a_Panel: PanelContainer = get_node("Panel")
@onready var _a_Call_Sets: OptionButton = get_node("Panel/Margin/VBox/HSplit/Left/Call_Sets/Options")
@onready var _a_Locales: OptionButton = get_node("Panel/Margin/VBox/HSplit/Left/Locales/Options")
@onready var _a_Frequency: SpinBox = get_node("Panel/Margin/VBox/HSplit/Left/HBox_2/Frequency/Value")
@onready var _a_Variation: SpinBox = get_node("Panel/Margin/VBox/HSplit/Left/HBox_2/Variation/Value")
@onready var _a_Types: VBoxContainer = get_node("Panel/Margin/VBox/HSplit/Right/Types/Scroll/VBox")

var _a_call_set_idxs: Dictionary[String, int] = {} # Match name to idx
var _a_locale_idxs: Dictionary[String, int] = {} # Match locale to idx
var _a_map_ID: int
var _a_game_mode: String
var _a_ready: bool = false

func _ready() -> void:
	_a_Open.pressed.connect(_on_Open_pressed)
	_a_Call_Sets.item_selected.connect(_on_Call_Sets_item_selected)
	_a_Locales.item_selected.connect(_on_Locales_item_selected)
	_a_Frequency.value_changed.connect(_on_Frequency_value_changed)
	_a_Variation.value_changed.connect(_on_Variation_value_changed)
	
	_a_Frequency.set_value_no_signal(10.0)
	_a_Variation.set_value_no_signal(0.0)

func _update_call_sets() -> void:
	var sets_path: String = Global.get_sets_path()
	var dir = DirAccess.open(sets_path)
	if dir == null:
		return
	
	_a_Call_Sets.clear()
	_a_call_set_idxs.clear()
	
	dir.list_dir_begin()
	var file_name: String = dir.get_next()
	var idx: int = 0
	while !file_name.is_empty():
		if dir.current_is_dir():
			var data_path: String = _a_SET_DATA_PATH % file_name
			var data: Dictionary = Data_Parser.load_json_data(data_path)
			if data != null:
				var map_ID: int = int(data["Map"]["ID"]) 
				var game_mode: String = data["Mode"]["ID"]
				if _a_map_ID == map_ID && _a_game_mode == game_mode:
					var call_set_name: String = data["Name"]
					_a_Call_Sets.add_item(call_set_name)
					_a_Call_Sets.set_item_metadata(idx, data)
					_a_call_set_idxs[call_set_name] = idx
					idx += 1
		
		file_name = dir.get_next()
	
	if _a_Call_Sets.get_item_count() > 0:
		_selected_call_set_changed()
	else:
		_a_Locales.clear()
		_delete_types()

func _selected_call_set_changed() -> void:
	var data: Dictionary = _a_Call_Sets.get_selected_metadata()
	var locales: Array[String]; locales.assign(data["Localization"]["Locales"])
	var types: Array[String]; types.assign(data["Types"])
	_update_locales(locales)
	_update_types(types)
	
	data_updated.emit("Call_Set", data)

func _update_locales(p_locales: Array[String]) -> void:
	_a_Locales.clear()
	_a_locale_idxs.clear()
	for i: int in p_locales.size():
		var locale: String = p_locales[i]
		var locale_text: String = tr(_a_LEAGUE_LOCALE_LOC_ID % locale.to_upper())
		_a_Locales.add_item(locale_text)
		_a_Locales.set_item_metadata(i, locale)
		_a_locale_idxs[locale] = i

func _update_types(p_types: Array[String]) -> void:
	_delete_types()
	for type: String in p_types:
		var instance: MainLobbyTypeEntry = _a_Type_Entry_Scene.instantiate()
		instance.active_toggled.connect(_on_Type_Entry_active_toggled)
		instance.set_active.call_deferred(true)
		instance.set_type.call_deferred(type)
		_a_Types.add_child(instance)

func _delete_types() -> void:
	for child: MainLobbyTypeEntry in _a_Types.get_children():
		child.queue_free()

func set_map_ID(p_map_ID: int) -> void:
	_a_map_ID = p_map_ID
	if !_a_game_mode.is_empty():
		_update_call_sets()
		_a_ready = true

func set_game_mode(p_game_mode: String) -> void:
	_a_game_mode = p_game_mode
	if _a_map_ID != -1:
		_update_call_sets()
		_a_ready = true

func get_ready() -> bool:
	return _a_ready

func _get_active_types() -> Array[String]:
	var types: Array[String] = []
	for child: MainLobbyTypeEntry in _a_Types.get_children():
		if child.is_active():
			var type: String = child.get_type()
			types.push_back(type)
	
	return types

func _get_valid_calls(p_data: Dictionary, p_types: Array[String]) -> Array[Dictionary]:
	var calls: Array[Dictionary] = []
	for args: Dictionary in p_data["Calls"]:
		var call_types: Array[String]; call_types.assign(args["Types"])
		var valid: bool = true
		for call_type: String in call_types:
			if !p_types.has(call_type):
				valid = false
				break
		
		if valid:
			calls.push_back(args)
	
	return calls

func set_data(p_data: Dictionary) -> void:
	set_map_ID(int(p_data["Call_Set"]["Map"]["ID"]))
	set_game_mode(p_data["Call_Set"]["Mode"]["ID"])
	_a_Call_Sets.select(_a_call_set_idxs[p_data["Call_Set"]["Name"]])
	_selected_call_set_changed()
	await get_tree().process_frame
	await get_tree().process_frame
	_a_Locales.select(_a_locale_idxs[p_data["Locale"]])
	_a_Frequency.set_value_no_signal(p_data["Frequency"])
	_a_Variation.set_value_no_signal(p_data["Variation"])
	
	var active_types: Array[String]; active_types.assign(p_data["Active_Types"])
	for child: MainLobbyTypeEntry in _a_Types.get_children():
		var type: String = child.get_type()
		child.set_active(active_types.has(type))

func get_data() -> Dictionary:
	var data: Dictionary = {}
	data["Call_Set"] = _a_Call_Sets.get_selected_metadata()
	data["Locale"] = _a_Locales.get_selected_metadata()
	data["Frequency"] = _a_Frequency.get_value()
	data["Variation"] = _a_Variation.get_value()
	data["Active_Types"] = _get_active_types()
	
	return data

func _on_Open_pressed() -> void:
	_a_Panel.visible = !_a_Panel.visible

func _on_Call_Sets_item_selected(_p_idx: int) -> void:
	_selected_call_set_changed()

func _on_Locales_item_selected(p_idx: int) -> void:
	var locale: String = _a_Locales.get_item_metadata(p_idx)
	data_updated.emit("Locale", locale)

func _on_Frequency_value_changed(p_value: float) -> void:
	data_updated.emit("Frequency", p_value)

func _on_Variation_value_changed(p_value: float) -> void:
	data_updated.emit("Variation", p_value)

func _on_Type_Entry_active_toggled() -> void:
	var active_types: Array[String] = _get_active_types()
	data_updated.emit("Active_Types", active_types)
