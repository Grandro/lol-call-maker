extends VBoxContainer
class_name CallEditorSettingsMenuGeneral

signal closed(p_map_idx: int, p_map_ID: String, p_mode_idx: int, p_mode_ID: String,
			  p_allowed_lanes: Dictionary[String, int])

@onready var _a_Return: Button = get_node("Return")
@onready var _a_Map_Image: TextureRect = get_node("HBox/Map/VBox/HBox/Image")
@onready var _a_Map_Options: OptionButton = get_node("HBox/Map/VBox/HBox/Options")
@onready var _a_Mode_Image: TextureRect = get_node("HBox/Mode/VBox/HBox/Image")
@onready var _a_Mode_Options: OptionButton = get_node("HBox/Mode/VBox/HBox/Options")

var _a_maps_data: Dictionary
var _a_map_idx: int = -1
var _a_map_ID: String = ""
var _a_mode_idx: int = -1
var _a_mode_ID: String = ""
var _a_allowed_lanes: Dictionary[String, int] = {}

func _ready() -> void:
	_a_Return.pressed.connect(_on_Return_pressed)
	_a_Map_Options.item_selected.connect(_on_Map_Options_item_selected)
	_a_Mode_Options.item_selected.connect(_on_Mode_Options_item_selected)
	
	_a_maps_data = Databases.get_data("Maps")

func open() -> void:
	show()

func close() -> void:
	hide()
	closed.emit(_a_map_idx, _a_map_ID, _a_mode_idx, _a_mode_ID, _a_allowed_lanes)

func update_maps(p_map_idx: int, p_mode_idx: int) -> void:
	_a_map_idx = p_map_idx
	_a_mode_idx = p_mode_idx
	_a_Map_Options.clear()
	
	var maps_keys: Array[String]; maps_keys.assign(_a_maps_data.keys())
	for i: int in maps_keys.size():
		var key: String = maps_keys[i]
		var map_data: MapData = _a_maps_data[key]
		var map_name: String = tr("MAP_%s" % map_data.get_name_())
		_a_Map_Options.add_item(map_name)
		_a_Map_Options.set_item_metadata(i, key)
	
	_a_Map_Options.select(p_map_idx)
	_a_map_ID = _a_Map_Options.get_selected_metadata()
	_set_map_texture()
	
	_update_modes(p_mode_idx)

func _update_modes(p_mode_idx: int) -> void:
	_a_Mode_Options.clear()
	var map_data: MapData = _a_maps_data[_a_map_ID]
	var map_modes: Dictionary[String, MapModeData] = map_data.get_modes()
	var data_keys: Array[String] = map_modes.keys()
	for i: int in data_keys.size():
		var key: String = data_keys[i]
		var mode_name: String = tr("MODE_%s" % key)
		_a_Mode_Options.add_item(mode_name)
		_a_Mode_Options.set_item_metadata(i, key)
	
	_a_Mode_Options.select(p_mode_idx)
	_a_mode_ID = _a_Mode_Options.get_selected_metadata()
	var mode_data: MapModeData = map_modes[_a_mode_ID]
	_a_allowed_lanes = mode_data.get_allowed_lanes()
	_set_mode_texture()

func _set_map_texture() -> void:
	var map_data: MapData = _a_maps_data[_a_map_ID]
	var file_name: String = map_data.get_file_name()
	Cache_Handler.get_map_background(file_name, _CB_Cache_Handler_Map_Background.bind(_a_Map_Image))

func _set_mode_texture() -> void:
	var map_data: MapData = _a_maps_data[_a_map_ID]
	var mode_data: MapModeData = map_data.get_mode(_a_mode_ID)
	var file_name: String = mode_data.get_file_name()
	Cache_Handler.get_map_background(file_name, _CB_Cache_Handler_Map_Background.bind(_a_Mode_Image))

func _on_Return_pressed() -> void:
	close()

func _on_Map_Options_item_selected(p_idx: int) -> void:
	var ID: String = _a_Map_Options.get_item_metadata(p_idx)
	_a_map_idx = p_idx
	_a_map_ID = ID
	
	_set_map_texture()
	_update_modes(_a_mode_idx)

func _on_Mode_Options_item_selected(p_idx: int) -> void:
	var ID: String = _a_Mode_Options.get_item_metadata(p_idx)
	var map_data: MapData = _a_maps_data[_a_map_ID]
	var mode_data: MapModeData = map_data.get_mode(ID)
	_a_mode_idx = p_idx
	_a_mode_ID = ID
	_a_allowed_lanes = mode_data.get_allowed_lanes()
	
	_set_mode_texture()

func _CB_Cache_Handler_Map_Background(p_texture: Texture, p_instance: TextureRect) -> void:
	p_instance.set_texture(p_texture)
