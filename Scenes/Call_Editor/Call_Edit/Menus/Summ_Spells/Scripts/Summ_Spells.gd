extends CallEditorCallEditMenuBase
class_name CallEditorCallMenuSummSpells

var _a_Scroll_List_Scene: PackedScene = preload("res://Scenes/Call_Editor/Conditions/Scroll_List.tscn")
var _a_Entry_Scene: PackedScene = preload("res://Scenes/Call_Editor/Entry/Entry.tscn")

@onready var _a_Conditions: CallEditorConditions = get_node("VBox/Scroll/VBox/Conditions")
@onready var _a_Activate_Active: CheckButton = get_node("VBox/Scroll/VBox/Activate/Active/Value")
@onready var _a_Activate: ScrollContainer = get_node("VBox/Scroll/VBox/Activate/Scroll")
@onready var _a_Summ_Spell_Select: CallEditorCallMenuSummSpellsSummSpellSelect = get_node("Summ_Spell_Select")

var _a_data: Dictionary = {}

var _a_scroll_lists: Array[CallEditorConditionsScrollList] = []
var _a_instance: CallEditorEntry = null
var _a_type: String = ""
var _a_select_caller: Control = null

func _ready() -> void:
	_a_Conditions.entry_pressed.connect(_on_Conditions_entry_pressed)
	_a_Activate_Active.toggled.connect(_on_Activate_Active_toggled)
	_a_Summ_Spell_Select.summ_spell_selected.connect(_on_Summ_Spell_Select_summ_spell_selected)
	
	_init_data()
	
	_a_Activate.hide()
	_a_Summ_Spell_Select.hide()

func open(p_entry_data: Dictionary, p_call_set: Dictionary) -> void:
	super(p_entry_data, p_call_set)
	
	var data: Dictionary = p_entry_data["Summ_Spells"]
	var allowed_lanes: Dictionary[String, int]; allowed_lanes.assign(p_call_set["Allowed_Lanes"])
	_a_Summ_Spell_Select.set_call_set(p_call_set)
	_a_Conditions.set_allowed_lanes(allowed_lanes)
	_a_Conditions.menu_opening(data["Conditions"], "Summ_Spells")
	
	_a_Activate_Active.set_pressed(data["Activate"]["Active"])
	_a_Activate.set_visible(data["Activate"]["Active"])
	_prep(_a_Activate, "Activate", "Activate")

func close() -> void:
	var data: Dictionary = _a_entry_data["Summ_Spells"]
	_a_Conditions.menu_closing(data["Conditions"])
	
	data["Activate"]["Active"] = _a_Activate_Active.is_pressed()
	data["Activate"]["Activate"] = _a_data["Activate"].keys()
	
	for child: CallEditorConditionsScrollList in _a_scroll_lists:
		child.queue_free()
	_a_scroll_lists.clear()
	
	_a_Summ_Spell_Select.hide()
	super()

func _init_data() -> void:
	_a_data["Activate"] = {}

func _instantiate_entry(p_key: String, p_type: String) -> CallEditorEntry:
	var instance: CallEditorEntry = _a_Entry_Scene.instantiate()
	instance.pressed.connect(_on_Entry_pressed.bind(instance, p_type))
	instance.set_name(p_key)
	instance.set_key(p_key)
	Cache_Handler.get_summ_spell_icon(p_key, _CB_Cache_Handler_Summ_Spell_Icon.bind(instance))
	
	return instance

func _get_excluded(p_type: String) -> Array[String]:
	var excluded: Array[String]; excluded.assign(_a_data[p_type].keys())
	return excluded

func set_entry_data(p_key: String, p_texture: Texture) -> void:
	var last_key: String = _a_instance.get_key()
	_a_instance.set_key(p_key)
	_a_instance.set_texture_normal(p_texture)
	
	if last_key != "-1":
		_a_data[_a_type].erase(last_key)
	if p_key != "-1":
		_a_data[_a_type][p_key] = _a_instance

func _prep(p_parent: Control, p_type1: String, p_type2: String) -> void:
	var keys: Array[String]; keys.assign(_a_entry_data["Summ_Spells"][p_type1][p_type2])
	var scroll_list_instance: CallEditorConditionsScrollList = _a_Scroll_List_Scene.instantiate()
	scroll_list_instance.add_pressed.connect(_on_Add_pressed.bind(scroll_list_instance, p_type2))
	scroll_list_instance.delete_pressed.connect(_on_Delete_pressed.bind(scroll_list_instance, p_type2))
	
	for i: int in 6:
		var key: String = "-1"
		if keys.size() > i:
			key = keys[i]
		
		var instance: CallEditorEntry = _instantiate_entry(key, p_type2)
		if key != "-1":
			_a_data[p_type2][key] = instance
		scroll_list_instance.add_instance.call_deferred(instance)
	
	_a_scroll_lists.push_back(scroll_list_instance)
	p_parent.add_child(scroll_list_instance)

func _on_Summ_Spell_Select_summ_spell_selected(p_key: String, p_texture: Texture) -> void:
	_a_select_caller.set_entry_data(p_key, p_texture)

func _on_Conditions_entry_pressed(p_excluded: Array[String]) -> void:
	_a_select_caller = _a_Conditions
	_a_Summ_Spell_Select.open(p_excluded)

func _on_Activate_Active_toggled(p_pressed: bool) -> void:
	_a_Activate.set_visible(p_pressed)

func _on_Add_pressed(p_scroll_list: CallEditorConditionsScrollList, p_type: String) -> void:
	var instance: CallEditorEntry = _instantiate_entry("-1", p_type)
	p_scroll_list.add_instance(instance)

func _on_Delete_pressed(p_scroll_list: CallEditorConditionsScrollList, p_type: String) -> void:
	var instance_count: int = p_scroll_list.get_instance_count()
	if instance_count == 0:
		return
	
	var instance: CallEditorEntry = p_scroll_list.get_last_instance()
	var key: String = instance.get_key()
	instance.queue_free()
	
	if key != "-1":
		_a_data[p_type].erase(key)

func _on_Entry_pressed(p_instance: CallEditorEntry, p_type: String) -> void:
	_a_instance = p_instance
	_a_type = p_type
	_a_select_caller = self
	
	var excluded: Array[String] = _get_excluded(p_type)
	_a_Summ_Spell_Select.open(excluded)

func _CB_Cache_Handler_Summ_Spell_Icon(p_texture: Texture, p_instance: CallEditorEntry) -> void:
	p_instance.set_texture_normal(p_texture)
