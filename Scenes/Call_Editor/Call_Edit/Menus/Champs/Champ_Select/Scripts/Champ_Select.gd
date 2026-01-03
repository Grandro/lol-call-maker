extends Control
class_name CallEditorCallMenuChampsChampSelect

signal champ_selected(p_key: String, p_texture: Texture)

var _a_Lane_Entry_Scene: PackedScene = preload("res://Scenes/Call_Editor/Call_Edit/Menus/Champs/Champ_Select/Lane_Entry.tscn")
var _a_Entry_Scene: PackedScene = preload("res://Scenes/Call_Editor/Entry/Entry.tscn")

const _a_ACTIVE_COLOR: Color = Color(1, 1, 1, 1)
const _a_INACTIVE_COLOR: Color = Color(0, 0, 0, 1)

@onready var _a_Lanes: HBoxContainer = get_node("HBox/Lanes")
@onready var _a_Search: LineEdit = get_node("HBox/HBox/Search")
@onready var _a_Return: Button = get_node("HBox/Return")
@onready var _a_Champs: GridContainer = get_node("Scroll/Champs")
@onready var _a_Info: Popup = get_node("Info")
@onready var _a_Name_Value: Label = get_node("Info/Panel/VBox/Name")
@onready var _a_Desc_Value: Label = get_node("Info/Panel/VBox/Desc")
@onready var _a_Attack_Desc: Label = get_node("Info/Panel/VBox/Stats/Attack/Desc")
@onready var _a_Attack_Value: Label = get_node("Info/Panel/VBox/Stats/Attack/Value")
@onready var _a_Defense_Desc: Label = get_node("Info/Panel/VBox/Stats/Defense/Desc")
@onready var _a_Defense_Value: Label = get_node("Info/Panel/VBox/Stats/Defense/Value")
@onready var _a_Magic_Desc: Label = get_node("Info/Panel/VBox/Stats/Magic/Desc")
@onready var _a_Magic_Value: Label = get_node("Info/Panel/VBox/Stats/Magic/Value")
@onready var _a_Difficulty_Desc: Label = get_node("Info/Panel/VBox/Stats/Difficulty/Desc")
@onready var _a_Difficulty_Value: Label = get_node("Info/Panel/VBox/Stats/Difficulty/Value")
@onready var _a_Tags_Desc: Label = get_node("Info/Panel/VBox/Tags/Desc")
@onready var _a_Tags_Value: Label = get_node("Info/Panel/VBox/Tags/Value")
@onready var _a_Info_Select: Button = get_node("Info/Panel/VBox/Select")

var _a_lanes_data: Dictionary
var _a_lane_buttons: Dictionary[String, TextureButton] = {}
var _a_lanes_active: Dictionary[String, bool] = {}
var _a_excluded: Array[String] = []
var _a_key: String = ""
var _a_texture: Texture2D = null

func _ready() -> void:
	_a_Search.text_changed.connect(_on_Search_text_changed)
	_a_Return.pressed.connect(_on_Return_pressed)
	_a_Info_Select.pressed.connect(_on_Info_Select_pressed)
	
	_a_lanes_data = Databases.get_data("Lanes")
	
	_instantiate_lane_buttons()
	_instantiate_champs()
	
	for lane: String in Global.get_lanes():
		_a_lanes_active[lane] = true
	
	_a_Attack_Desc.set_text(tr("ATTACK") + ":")
	_a_Defense_Desc.set_text(tr("DEFENSE") + ":")
	_a_Magic_Desc.set_text(tr("MAGIC") + ":")
	_a_Difficulty_Desc.set_text(tr("DIFFICULTY") + ":")
	_a_Tags_Desc.set_text(tr("TAGS") + ":")
	
	_a_Info.hide()

func open(p_lane: String, p_excluded: Array[String]) -> void:
	_a_excluded = p_excluded

	for lane: String in _a_lanes_active:
		_set_lane_button_active(lane, lane == p_lane)
	
	_a_Search.set_text("")
	_update_champ_list()
	show()

func close() -> void:
	hide()
	_a_Info.hide()

func _instantiate_lane_buttons() -> void:
	for lane: String in Global.get_lanes():
		var instance: TextureButton = _a_Lane_Entry_Scene.instantiate()
		instance.pressed.connect(_on_Lane_Button_pressed.bind(lane))
		instance.set_name(lane)
		instance.set_tooltip_text(tr(lane.to_upper()))
		
		var lane_data: LaneData = _a_lanes_data[lane]
		var lane_name: String = lane_data.get_name_()
		Cache_Handler.get_pos_icon(lane_name, _CB_Cache_Handler_Pos_Icon.bind(instance))
		
		_a_lane_buttons[lane] = instance
		_a_Lanes.add_child(instance)

func _instantiate_champs() -> void:
	var locale: String = TranslationServer.get_locale()
	var champ_data: Dictionary = Cache_Handler.get_champ_data(locale)
	
	_instantiate_none_champ()
	
	for champ_key: String in champ_data["data"]:
		var data: Dictionary = champ_data["data"][champ_key]
		var key: String = data["key"]
		var champ_name: String = champ_data["data"][champ_key]["name"]
		var tags: Array[String]; tags.assign(data["tags"])
		var instance: CallEditorEntry = _a_Entry_Scene.instantiate()
		instance.pressed.connect(_on_Entry_pressed.bind(data, instance))
		instance.set_name(champ_name)
		instance.set_key(key)
		instance.set_name_(champ_name)
		instance.set_tags(tags)
		Cache_Handler.get_champ_icon(key, _CB_Cache_Handler_Champ_Icon.bind(instance))

		_a_Champs.add_child(instance)

func _set_lane_button_active(p_lane: String, p_active: bool) -> void:
	var button: TextureButton = _a_lane_buttons[p_lane]
	_a_lanes_active[p_lane] = p_active
	
	if p_active:
		button.set_modulate(_a_ACTIVE_COLOR)
	else:
		button.set_modulate(_a_INACTIVE_COLOR)

func _update_champ_list(p_text: String = "") -> void:
	for i: int in range(1, _a_Champs.get_child_count()):
		var instance: CallEditorEntry = _a_Champs.get_child(i)
		instance.hide()
		
		var key: String = instance.get_key()
		if _a_excluded.has(key):
			continue
		
		var champ_name: String = instance.get_name_()
		if !(p_text in champ_name) && !p_text.is_empty():
			continue
		
		var tags: Array[String] = instance.get_tags()
		if !_is_tags_active(tags):
			continue
		
		instance.show()

func _instantiate_none_champ() -> void:
	var data: Dictionary = {}
	data["key"] = "-1"
	data["name"] = "None"
	data["blurb"] = ""
	data["info"] = {}
	data["info"]["attack"] = -1
	data["info"]["defense"] = -1
	data["info"]["magic"] = -1
	data["info"]["difficulty"] = -1
	data["tags"] = ["None", "None"]
	
	var instance: CallEditorEntry = _a_Entry_Scene.instantiate()
	instance.pressed.connect(_on_Entry_pressed.bind(data, instance))
	instance.set_name("None")
	instance.set_key("-1")
	Cache_Handler.get_champ_icon("-1", _CB_Cache_Handler_Champ_Icon.bind(instance))
	
	_a_Champs.add_child(instance)

func _is_tags_active(p_tags: Array[String]) -> bool:
	for lane: String in _a_lanes_data:
		var lane_data: LaneData = _a_lanes_data[lane]
		var selectable: bool = lane_data.get_selectable()
		if selectable:
			if _a_lanes_active[lane]:
				for tag: String in p_tags:
					var lane_tags = lane_data.get_tags()
					if lane_tags.has(tag):
						return true
	
	return false

func _on_Search_text_changed(p_text: String) -> void:
	_update_champ_list(p_text)

func _on_Return_pressed() -> void:
	close()

func _on_Info_Select_pressed() -> void:
	close()
	champ_selected.emit(_a_key, _a_texture)

func _on_Lane_Button_pressed(p_name: String) -> void:
	var active: bool = !_a_lanes_active[p_name]
	_set_lane_button_active(p_name, active)
	
	var text: String = _a_Search.get_text()
	_update_champ_list(text)

func _on_Entry_pressed(p_data: Dictionary, p_entry: CallEditorEntry) -> void:
	_a_Name_Value.set_text(p_data["name"])
	_a_Desc_Value.set_text(p_data["blurb"])
	_a_Attack_Value.set_text(str(p_data["info"]["attack"]))
	_a_Defense_Value.set_text(str(p_data["info"]["defense"]))
	_a_Magic_Value.set_text(str(p_data["info"]["magic"]))
	_a_Difficulty_Value.set_text(str(p_data["info"]["difficulty"]))
	
	_a_key = p_entry.get_key()
	_a_texture = p_entry.get_texture_normal()
	
	var tags_text: String = ""
	for i: int in p_data["tags"].size():
		tags_text += tr(p_data["tags"][i].to_upper())
		if i != p_data["tags"].size() - 1:
			tags_text += ", "
	_a_Tags_Value.set_text(tags_text)
	
	_a_Info.popup_centered(Vector2(400, 588))

func _CB_Cache_Handler_Pos_Icon(p_texture: Texture, p_instance: TextureButton) -> void:
	p_instance.set_texture_normal(p_texture)

func _CB_Cache_Handler_Champ_Icon(p_texture: Texture, p_instance: CallEditorEntry) -> void:
	p_instance.set_texture_normal(p_texture)
