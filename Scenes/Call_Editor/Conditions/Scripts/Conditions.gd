extends VBoxContainer
class_name CallEditorConditions

signal entry_pressed()

const _a_BASE_LOC_ID: String = "CALL_EDITOR_CALL_EDIT_%s_CONDITIONS_%s"

var _a_Entry_Scene: PackedScene = preload("res://Scenes/Call_Editor/Entry/Entry.tscn")
var _a_Lane_Entry_Scene: PackedScene = preload("res://Scenes/Call_Editor/Conditions/Lane_Entry.tscn")
var _a_Scroll_List_Scene: PackedScene = preload("res://Scenes/Call_Editor/Conditions/Scroll_List.tscn")

@onready var _a_Active: CheckButton = get_node("Active/Value")
@onready var _a_Active_Desc: Label = get_node("Active/Desc")
@onready var _a_Game: VBoxContainer = get_node("Game")
@onready var _a_Game_Expand: Button = get_node("Game/Expand")
@onready var _a_Game_VBox: VBoxContainer = get_node("Game/VBox")
@onready var _a_Game_Needed_Heading: Label = get_node("Game/VBox/Needed/Heading")
@onready var _a_Game_Needed: VBoxContainer = get_node("Game/VBox/Needed/VBox")
@onready var _a_Game_Needed_Lanes_Heading: Label = get_node("Game/VBox/Needed_Lanes/Heading")
@onready var _a_Game_Needed_Lanes: VBoxContainer = get_node("Game/VBox/Needed_Lanes/Lanes")
@onready var _a_Game_Needed_Lanes_Only_Affected: CheckButton = get_node("Game/VBox/Needed_Lanes/Only_Affected/Value")
@onready var _a_Game_Forbidden_Heading: Label = get_node("Game/VBox/Forbidden/Heading")
@onready var _a_Game_Forbidden: VBoxContainer = get_node("Game/VBox/Forbidden/VBox")
@onready var _a_Game_Forbidden_Lanes_Heading: Label = get_node("Game/VBox/Forbidden_Lanes/Heading")
@onready var _a_Game_Forbidden_Lanes: VBoxContainer = get_node("Game/VBox/Forbidden_Lanes/Lanes")
@onready var _a_Game_Forbidden_Lanes_Only_Affected: CheckButton = get_node("Game/VBox/Forbidden_Lanes/Only_Affected/Value")
@onready var _a_My: VBoxContainer = get_node("My")
@onready var _a_My_Expand: Button = get_node("My/Expand")
@onready var _a_My_VBox: VBoxContainer = get_node("My/VBox")
@onready var _a_My_Needed_Heading: Label = get_node("My/VBox/Needed/Heading")
@onready var _a_My_Needed: VBoxContainer = get_node("My/VBox/Needed/VBox")
@onready var _a_My_Needed_Lanes_Heading: Label = get_node("My/VBox/Needed_Lanes/Heading")
@onready var _a_My_Needed_Lanes: VBoxContainer = get_node("My/VBox/Needed_Lanes/Lanes")
@onready var _a_My_Needed_Lanes_Only_Affected: CheckButton = get_node("My/VBox/Needed_Lanes/Only_Affected/Value")
@onready var _a_My_Forbidden_Heading: Label = get_node("My/VBox/Forbidden/Heading")
@onready var _a_My_Forbidden: VBoxContainer = get_node("My/VBox/Forbidden/VBox")
@onready var _a_My_Forbidden_Lanes_Heading: Label = get_node("My/VBox/Forbidden_Lanes/Heading")
@onready var _a_My_Forbidden_Lanes: VBoxContainer = get_node("My/VBox/Forbidden_Lanes/Lanes")
@onready var _a_My_Forbidden_Lanes_Only_Affected: CheckButton = get_node("My/VBox/Forbidden_Lanes/Only_Affected/Value")
@onready var _a_Their: VBoxContainer = get_node("Their")
@onready var _a_Their_Expand: Button = get_node("Their/Expand")
@onready var _a_Their_VBox: VBoxContainer = get_node("Their/VBox")
@onready var _a_Their_Needed_Heading: Label = get_node("Their/VBox/Needed/Heading")
@onready var _a_Their_Needed: VBoxContainer = get_node("Their/VBox/Needed/VBox")
@onready var _a_Their_Needed_Lanes_Heading: Label = get_node("Their/VBox/Needed_Lanes/Heading")
@onready var _a_Their_Needed_Lanes: VBoxContainer = get_node("Their/VBox/Needed_Lanes/Lanes")
@onready var _a_Their_Needed_Lanes_Only_Affected: CheckButton = get_node("Their/VBox/Needed_Lanes/Only_Affected/Value")
@onready var _a_Their_Forbidden_Heading: Label = get_node("Their/VBox/Forbidden/Heading")
@onready var _a_Their_Forbidden: VBoxContainer = get_node("Their/VBox/Forbidden/VBox")
@onready var _a_Their_Forbidden_Lanes_Heading: Label = get_node("Their/VBox/Forbidden_Lanes/Heading")
@onready var _a_Their_Forbidden_Lanes: VBoxContainer = get_node("Their/VBox/Forbidden_Lanes/Lanes")
@onready var _a_Their_Forbidden_Lanes_Only_Affected: CheckButton = get_node("Their/VBox/Forbidden_Lanes/Only_Affected/Value")

var _a_lanes_data: Dictionary
var _a_allowed_lanes: Dictionary[String, int]
var _a_data: Dictionary = {}
var _a_type: String = "" # Champs/Items/Summ_Spells

var _a_scroll_lists: Array[CallEditorConditionsScrollList] = []
var _a_instance: CallEditorEntry = null
var _a_type1: String = "" # Game/My/Their
var _a_type2: String = "" # Needed/Forbidden
var _a_lane: String = ""

func _ready() -> void:
	_a_Active.toggled.connect(_on_Active_toggled)
	_a_Game_Expand.toggled.connect(_on_Game_Expand_toggled)
	_a_My_Expand.toggled.connect(_on_My_Expand_toggled)
	_a_Their_Expand.toggled.connect(_on_Their_Expand_toggled)
	_a_Game_Needed_Lanes_Only_Affected.toggled.connect(_on_Only_Affected_toggled.bind("Game", "Needed_Lanes"))
	_a_Game_Forbidden_Lanes_Only_Affected.toggled.connect(_on_Only_Affected_toggled.bind("Game", "Forbidden_Lanes"))
	_a_My_Needed_Lanes_Only_Affected.toggled.connect(_on_Only_Affected_toggled.bind("My", "Needed_Lanes"))
	_a_My_Forbidden_Lanes_Only_Affected.toggled.connect(_on_Only_Affected_toggled.bind("My", "Forbidden_Lanes"))
	_a_Their_Needed_Lanes_Only_Affected.toggled.connect(_on_Only_Affected_toggled.bind("Their", "Needed_Lanes"))
	_a_Their_Forbidden_Lanes_Only_Affected.toggled.connect(_on_Only_Affected_toggled.bind("Their", "Forbidden_Lanes"))
	
	_init_data()
	
	_a_Game.hide()
	_a_My.hide()
	_a_Their.hide()
	_a_Game_VBox.hide()
	_a_My_VBox.hide()
	_a_Their_VBox.hide()
	
	_a_lanes_data = Databases.get_data("Lanes")

func menu_opening(p_data: Dictionary, p_type: String) -> void:
	_a_type = p_type
	_set_headings_text()
	_prep_all(p_data)

func menu_closing(p_data: Dictionary) -> void:
	p_data["Active"] = _a_Active.is_pressed()
	
	for type1: String in ["Game", "My", "Their"]:
		for type2: String in ["Needed", "Forbidden"]:
			p_data[type1][type2].clear()
			for key: String in _a_data[type1][type2].keys():
				if key != "-1":
					p_data[type1][type2].push_back(key)
		
		for type2: String in ["Needed_Lanes", "Forbidden_Lanes"]:
			for lane: String in Global.get_lanes():
				if _a_data[type1][type2]["Lanes"].has(lane):
					if p_data[type1][type2]["Lanes"].has(lane):
						p_data[type1][type2]["Lanes"][lane].clear()
				else:
					if p_data[type1][type2]["Lanes"].has(lane):
						p_data[type1][type2]["Lanes"].erase(lane)
					continue
				
				p_data[type1][type2]["Lanes"][lane] = []
				for key: String in _a_data[type1][type2]["Lanes"][lane].keys():
					if key != "-1":
						p_data[type1][type2]["Lanes"][lane].push_back(key)
	
	p_data["Game"]["Needed_Lanes"]["Only_Affected"] = _a_Game_Needed_Lanes_Only_Affected.is_pressed()
	p_data["Game"]["Forbidden_Lanes"]["Only_Affected"] = _a_Game_Forbidden_Lanes_Only_Affected.is_pressed()
	p_data["My"]["Needed_Lanes"]["Only_Affected"] = _a_My_Needed_Lanes_Only_Affected.is_pressed()
	p_data["My"]["Forbidden_Lanes"]["Only_Affected"] = _a_My_Forbidden_Lanes_Only_Affected.is_pressed()
	p_data["Their"]["Needed_Lanes"]["Only_Affected"] = _a_Their_Needed_Lanes_Only_Affected.is_pressed()
	p_data["Their"]["Forbidden_Lanes"]["Only_Affected"] = _a_Their_Forbidden_Lanes_Only_Affected.is_pressed()
	
	for child: CallEditorConditionsScrollList in _a_My_Needed.get_children():
		child.queue_free()
	for child: CallEditorConditionsScrollList in _a_Their_Needed.get_children():
		child.queue_free()
	for child: CallEditorConditionsScrollList in _a_scroll_lists:
		child.queue_free()
	_a_scroll_lists.clear()
	
	_init_data()
	
	_delete_lanes(_a_Game_Needed_Lanes)
	_delete_lanes(_a_Game_Forbidden_Lanes)
	_delete_lanes(_a_My_Needed_Lanes)
	_delete_lanes(_a_My_Forbidden_Lanes)
	_delete_lanes(_a_Their_Needed_Lanes)
	_delete_lanes(_a_Their_Forbidden_Lanes)

func _delete_lanes(p_vbox: VBoxContainer) -> void:
	for child: CallEditorConditionsLaneEntry in p_vbox.get_children():
		child.queue_free()

func _init_data() -> void:
	_a_data["Game"] = {}
	_a_data["Game"]["Needed"] = {}
	_a_data["Game"]["Needed_Lanes"] = {}
	_a_data["Game"]["Needed_Lanes"]["Lanes"] = {}
	_a_data["Game"]["Needed_Lanes"]["Only_Affected"] = false
	_a_data["Game"]["Forbidden"] = {}
	_a_data["Game"]["Forbidden_Lanes"] = {}
	_a_data["Game"]["Forbidden_Lanes"]["Lanes"] = {}
	_a_data["Game"]["Forbidden_Lanes"]["Only_Affected"] = false
	_a_data["My"] = {}
	_a_data["My"]["Needed"] = {}
	_a_data["My"]["Needed_Lanes"] = {}
	_a_data["My"]["Needed_Lanes"]["Lanes"] = {}
	_a_data["My"]["Needed_Lanes"]["Only_Affected"] = false
	_a_data["My"]["Forbidden"] = {}
	_a_data["My"]["Forbidden_Lanes"] = {}
	_a_data["My"]["Forbidden_Lanes"]["Lanes"] = {}
	_a_data["My"]["Forbidden_Lanes"]["Only_Affected"] = false
	_a_data["Their"] = {}
	_a_data["Their"]["Needed"] = {}
	_a_data["Their"]["Needed_Lanes"] = {}
	_a_data["Their"]["Needed_Lanes"]["Lanes"] = {}
	_a_data["Their"]["Needed_Lanes"]["Only_Affected"] = false
	_a_data["Their"]["Forbidden"] = {}
	_a_data["Their"]["Forbidden_Lanes"] = {}
	_a_data["Their"]["Forbidden_Lanes"]["Lanes"] = {}
	_a_data["Their"]["Forbidden_Lanes"]["Only_Affected"] = false

func _instantiate_entry(p_key: String, p_type1: String, p_type2: String, p_lane: String) -> CallEditorEntry:
	var instance: CallEditorEntry = _a_Entry_Scene.instantiate()
	instance.pressed.connect(_on_Entry_pressed.bind(instance, p_type1, p_type2, p_lane))
	instance.set_name(p_key)
	instance.set_key(p_key)
	match _a_type:
		"Champs": Cache_Handler.get_champ_icon(p_key, _CB_Cache_Handler_Champ_Icon.bind(instance))
		"Items": Cache_Handler.get_item_icon(p_key, _CB_Cache_Handler_Item_Icon.bind(instance))
		"Summ_Spells": Cache_Handler.get_summ_spell_icon(p_key, _CB_Cache_Handler_Summ_Spell_Icon.bind(instance))
	
	return instance

func _set_headings_text() -> void:
	var type_upper: String = _a_type.to_upper()
	_a_Active_Desc.set_text(tr(_a_BASE_LOC_ID % [type_upper, "ACTIVE"]))
	_a_Game_Needed_Heading.set_text(tr(_a_BASE_LOC_ID % [type_upper, "GAME_NEEDED"]))
	_a_Game_Needed_Lanes_Heading.set_text(tr(_a_BASE_LOC_ID % [type_upper, "GAME_NEEDED_LANES"]))
	_a_Game_Forbidden_Heading.set_text(tr(_a_BASE_LOC_ID % [type_upper, "GAME_FORBIDDEN"]))
	_a_Game_Forbidden_Lanes_Heading.set_text(tr(_a_BASE_LOC_ID % [type_upper, "GAME_FORBIDDEN_LANES"]))
	_a_My_Needed_Heading.set_text(tr(_a_BASE_LOC_ID % [type_upper, "MY_NEEDED"]))
	_a_My_Needed_Lanes_Heading.set_text(tr(_a_BASE_LOC_ID % [type_upper, "MY_NEEDED_LANES"]))
	_a_My_Forbidden_Heading.set_text(tr(_a_BASE_LOC_ID % [type_upper, "MY_FORBIDDEN"]))
	_a_My_Forbidden_Lanes_Heading.set_text(tr(_a_BASE_LOC_ID % [type_upper, "MY_FORBIDDEN_LANES"]))
	_a_Their_Needed_Heading.set_text(tr(_a_BASE_LOC_ID % [type_upper, "THEIR_NEEDED"]))
	_a_Their_Needed_Lanes_Heading.set_text(tr(_a_BASE_LOC_ID % [type_upper, "THEIR_NEEDED_LANES"]))
	_a_Their_Forbidden_Heading.set_text(tr(_a_BASE_LOC_ID % [type_upper, "THEIR_FORBIDDEN"]))
	_a_Their_Forbidden_Lanes_Heading.set_text(tr(_a_BASE_LOC_ID % [type_upper, "THEIR_FORBIDDEN_LANES"]))

func _prep_all(p_data: Dictionary) -> void:
	_a_Active.set_pressed(p_data["Active"])
	_a_Game.set_visible(p_data["Active"])
	_a_My.set_visible(p_data["Active"])
	_a_Their.set_visible(p_data["Active"])
	
	_prep(p_data, "Game", "Needed", _a_Game_Needed)
	_prep_lanes(p_data, "Game", "Needed_Lanes", _a_Game_Needed_Lanes)
	_prep(p_data, "Game", "Forbidden", _a_Game_Forbidden)
	_prep_lanes(p_data, "Game", "Forbidden_Lanes", _a_Game_Forbidden_Lanes)
	
	_prep(p_data, "My", "Needed", _a_My_Needed)
	_prep_lanes(p_data, "My", "Needed_Lanes", _a_My_Needed_Lanes)
	_prep(p_data, "My", "Forbidden", _a_My_Forbidden)
	_prep_lanes(p_data, "My", "Forbidden_Lanes", _a_My_Forbidden_Lanes)
	
	_prep(p_data, "Their", "Needed", _a_Their_Needed)
	_prep_lanes(p_data, "Their", "Needed_Lanes", _a_Their_Needed_Lanes)
	_prep(p_data, "Their", "Forbidden", _a_Their_Forbidden)
	_prep_lanes(p_data, "Their", "Forbidden_Lanes", _a_Their_Forbidden_Lanes)
	
	_a_Game_Needed_Lanes_Only_Affected.set_pressed(p_data["Game"]["Needed_Lanes"]["Only_Affected"])
	_a_Game_Forbidden_Lanes_Only_Affected.set_pressed(p_data["Game"]["Forbidden_Lanes"]["Only_Affected"])
	_a_My_Needed_Lanes_Only_Affected.set_pressed(p_data["My"]["Needed_Lanes"]["Only_Affected"])
	_a_My_Forbidden_Lanes_Only_Affected.set_pressed(p_data["My"]["Forbidden_Lanes"]["Only_Affected"])
	_a_Their_Needed_Lanes_Only_Affected.set_pressed(p_data["Their"]["Needed_Lanes"]["Only_Affected"])
	_a_Their_Forbidden_Lanes_Only_Affected.set_pressed(p_data["Their"]["Forbidden_Lanes"]["Only_Affected"])

func _prep(p_data: Dictionary, p_type1: String, p_type2: String, p_parent: VBoxContainer) -> void:
	var keys: Array[String]; keys.assign(p_data[p_type1][p_type2])
	var instance: CallEditorConditionsScrollList = _a_Scroll_List_Scene.instantiate()
	instance.add_pressed.connect(_on_Scroll_List_add_pressed.bind(instance, p_type1, p_type2, "Fill"))
	instance.delete_pressed.connect(_on_Scroll_List_delete_pressed.bind(instance, p_type1, p_type2))
	
	_a_scroll_lists.push_back(instance)
	p_parent.add_child(instance)
	
	if keys.size() >= 5:
		for key: String in keys:
			var entry_instance: CallEditorEntry = _instantiate_entry(key, p_type1, p_type2, "Fill")
			_a_data[p_type1][p_type2][key] = entry_instance
			instance.add_instance.call_deferred(entry_instance)
	else:
		for i: int in 5:
			var key: String = "-1"
			if keys.size() > i:
				key = keys[i]
			
			var entry_instance: CallEditorEntry = _instantiate_entry(key, p_type1, p_type2, "Fill")
			if key != "-1":
				_a_data[p_type1][p_type2][key] = entry_instance
			instance.add_instance.call_deferred(entry_instance)

func _prep_lanes(p_data: Dictionary, p_type1: String, p_type2: String, p_vbox: VBoxContainer) -> void:
	var lanes: Dictionary = p_data[p_type1][p_type2]["Lanes"]
	for lane: String in _a_allowed_lanes:
		var entry_instance: CallEditorConditionsLaneEntry = _a_Lane_Entry_Scene.instantiate()
		var args: Array = [entry_instance, p_type1, p_type2, lane]
		entry_instance.add_pressed.connect(_on_Lane_Entry_add_pressed.bindv(args))
		entry_instance.delete_pressed.connect(_on_Lane_Entry_delete_pressed.bindv(args))
		entry_instance.set_name(lane)
		var lane_data: LaneData = _a_lanes_data[lane]
		var lane_name: String = lane_data.get_name_()
		Cache_Handler.get_pos_icon(lane_name, _CB_Cache_Handler_Pos_Icon.bind(entry_instance))
		
		if lanes.has(lane):
			for key: String in lanes[lane]:
				var instance: CallEditorEntry = _instantiate_entry(key, p_type1, p_type2, lane)
				if !_a_data[p_type1][p_type2]["Lanes"].has(lane):
					_a_data[p_type1][p_type2]["Lanes"][lane] = {}
				_a_data[p_type1][p_type2]["Lanes"][lane][key] = instance
				entry_instance.add_instance.call_deferred(instance)
		else:
			var instance: CallEditorEntry = _instantiate_entry("-1", p_type1, p_type2, lane)
			entry_instance.add_instance.call_deferred(instance)
		
		p_vbox.add_child(entry_instance)

func _get_excluded(p_type1: String, p_type2: String, p_lane: String) -> Array[String]:
	var excluded: Array[String] = []
	if "Lanes" in p_type2:
		if _a_data[p_type1][p_type2]["Lanes"].has(p_lane):
			excluded.assign(_a_data[p_type1][p_type2]["Lanes"][p_lane].keys())
	else:
		excluded.assign(_a_data[p_type1][p_type2].keys())
	
	return excluded

func set_entry_data(p_key: String, p_texture: Texture) -> void:
	var last_key: String = _a_instance.get_key()
	_a_instance.set_key(p_key)
	_a_instance.set_texture_normal(p_texture)
	
	if last_key != "-1":
		if "Lanes" in _a_type2:
			_a_data[_a_type1][_a_type2]["Lanes"][_a_lane].erase(last_key)
			if _a_data[_a_type1][_a_type2]["Lanes"][_a_lane].is_empty():
				_a_data[_a_type1][_a_type2]["Lanes"].erase(_a_lane)
		else:
			_a_data[_a_type1][_a_type2].erase(last_key)
	
	if p_key != "-1":
		if "Lanes" in _a_type2:
			if !_a_data[_a_type1][_a_type2]["Lanes"].has(_a_lane):
				_a_data[_a_type1][_a_type2]["Lanes"][_a_lane] = {}
			_a_data[_a_type1][_a_type2]["Lanes"][_a_lane][p_key] = _a_instance
		else:
			_a_data[_a_type1][_a_type2][p_key] = _a_instance
		
		var opposite: String
		if "Needed" in _a_type2:
			if "Lanes" in _a_type2:
				opposite = "Forbidden_Lanes"
			else:
				opposite = "Forbidden"
		else:
			if "Lanes" in _a_type2:
				opposite = "Needed_Lanes"
			else:
				opposite = "Needed"
		
		if "Lanes" in opposite:
			if _a_data[_a_type1][opposite]["Lanes"].has(_a_lane):
				if _a_data[_a_type1][opposite]["Lanes"][_a_lane].has(p_key):
					var instance: CallEditorEntry = _a_data[_a_type1][opposite]["Lanes"][_a_lane][p_key]
					instance.set_key("-1")
					match _a_type:
						"Champs": Cache_Handler.get_champ_icon("-1", _CB_Cache_Handler_Champ_Icon.bind(instance))
						"Items": Cache_Handler.get_item_icon("-1", _CB_Cache_Handler_Item_Icon.bind(instance))
						"Summ_Spells": Cache_Handler.get_summ_spell_icon("-1", _CB_Cache_Handler_Summ_Spell_Icon.bind(instance))
					
					_a_data[_a_type1][opposite]["Lanes"][_a_lane].erase(p_key)
					if _a_data[_a_type1][opposite]["Lanes"][_a_lane].is_empty():
						_a_data[_a_type1][opposite]["Lanes"].erase(_a_lane)
		else:
			if _a_data[_a_type1][opposite].has(p_key):
				var instance: CallEditorEntry = _a_data[_a_type1][opposite][p_key]
				instance.set_key("-1")
				match _a_type:
					"Champs": Cache_Handler.get_champ_icon("-1", _CB_Cache_Handler_Champ_Icon.bind(instance))
					"Items": Cache_Handler.get_item_icon("-1", _CB_Cache_Handler_Item_Icon.bind(instance))
					"Summ_Spells": Cache_Handler.get_summ_spell_icon("-1", _CB_Cache_Handler_Summ_Spell_Icon.bind(instance))
				
				_a_data[_a_type1][opposite].erase(p_key)

func set_allowed_lanes(p_allowed_lanes: Dictionary[String, int]) -> void:
	_a_allowed_lanes = p_allowed_lanes

func _on_Active_toggled(p_pressed: bool) -> void:
	_a_Game.set_visible(p_pressed)
	_a_My.set_visible(p_pressed)
	_a_Their.set_visible(p_pressed)

func _on_Game_Expand_toggled(p_pressed: bool) -> void:
	_a_Game_VBox.set_visible(p_pressed)

func _on_My_Expand_toggled(p_pressed: bool) -> void:
	_a_My_VBox.set_visible(p_pressed)

func _on_Their_Expand_toggled(p_pressed: bool) -> void:
	_a_Their_VBox.set_visible(p_pressed)

func _on_Only_Affected_toggled(p_toggled: bool, p_type1: String, p_type2: String) -> void:
	_a_data[p_type1][p_type2]["Only_Affected"] = p_toggled

func _on_Entry_pressed(p_instance, p_type1: String, p_type2: String, p_lane: String) -> void:
	_a_instance = p_instance
	_a_type1 = p_type1
	_a_type2 = p_type2
	_a_lane = p_lane
	
	var excluded: Array[String] = _get_excluded(p_type1, p_type2, p_lane)
	match _a_type:
		"Champs":
			var lane_name: String = p_lane
			if p_lane == "Lane":
				lane_name = "Fill"
			
			entry_pressed.emit(lane_name, excluded)
		"Items":
			entry_pressed.emit(excluded)
		"Summ_Spells":
			entry_pressed.emit(excluded)

func _on_Scroll_List_add_pressed(p_scroll_list, p_type1: String, p_type2: String, p_lane: String) -> void:
	var instance: CallEditorEntry = _instantiate_entry("-1", p_type1, p_type2, p_lane)
	p_scroll_list.add_instance(instance)

func _on_Scroll_List_delete_pressed(p_scroll_list: CallEditorConditionsScrollList, p_type1: String, p_type2: String) -> void:
	var instance_count: int = p_scroll_list.get_instance_count()
	if instance_count == 0:
		return
	
	var instance: CallEditorEntry = p_scroll_list.get_last_instance()
	var key: String = instance.get_key()
	instance.queue_free()
	
	if key != "-1":
		_a_data[p_type1][p_type2].erase(key)

func _on_Lane_Entry_add_pressed(p_instance: CallEditorConditionsLaneEntry, p_type1: String, p_type2: String, p_lane: String) -> void:
	var instance: CallEditorEntry = _instantiate_entry("-1", p_type1, p_type2, p_lane)
	p_instance.add_instance(instance)

func _on_Lane_Entry_delete_pressed(p_instance: CallEditorConditionsLaneEntry, p_type1: String, p_type2: String, p_lane: String) -> void:
	var instance_count: int = p_instance.get_instance_count()
	if instance_count == 0:
		return
	
	var instance: CallEditorEntry = p_instance.get_last_instance()
	var key: String = instance.get_key()
	instance.queue_free()
	
	if key != "-1":
		if _a_data[p_type1][p_type2]["Lanes"].size() == 1:
			_a_data[p_type1][p_type2]["Lanes"].erase(p_lane)
		else:
			_a_data[p_type1][p_type2]["Lanes"][p_lane].erase(key)

func _CB_Cache_Handler_Champ_Icon(p_texture: Texture, p_instance: CallEditorEntry) -> void:
	p_instance.set_texture_normal(p_texture)

func _CB_Cache_Handler_Item_Icon(p_texture: Texture, p_instance: CallEditorEntry) -> void:
	p_instance.set_texture_normal(p_texture)

func _CB_Cache_Handler_Summ_Spell_Icon(p_texture: Texture, p_instance: CallEditorEntry) -> void:
	p_instance.set_texture_normal(p_texture)

func _CB_Cache_Handler_Pos_Icon(p_texture: Texture, p_instance: CallEditorConditionsLaneEntry) -> void:
	p_instance.set_lane_texture.call_deferred(p_texture)
