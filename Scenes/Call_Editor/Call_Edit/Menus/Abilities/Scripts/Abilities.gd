extends CallEditorCallEditMenuBase
class_name CallEditorCallMenuAbilities

var _a_Active_Entry_Scene: PackedScene = preload("res://Scenes/Call_Editor/Call_Edit/Menus/Abilities/Activate_Entry.tscn")
var _a_Level_Entry_Scene: PackedScene = preload("res://Scenes/Call_Editor/Call_Edit/Menus/Abilities/Level_Entry.tscn")

const _a_ABILITY_BASE: String = "CALL_EDITOR_CALL_EDIT_ABILITIES_%s"
const _a_ABILITIES: Array[String] = ["Q", "W", "E", "R"]

@onready var _a_Activate_Active: CheckButton = get_node("VBox/Scroll/VBox/Activate/Active/Value")
@onready var _a_Activate: VBoxContainer = get_node("VBox/Scroll/VBox/Activate/VBox")
@onready var _a_Level_Active: CheckButton = get_node("VBox/Scroll/VBox/Level/Active/Value")
@onready var _a_Level: VBoxContainer = get_node("VBox/Scroll/VBox/Level/VBox")

func _ready() -> void:
	_a_Activate_Active.toggled.connect(_on_Activate_Active_toggled)
	_a_Level_Active.toggled.connect(_on_Level_Active_toggled)
	
	_instantiate_activate_entries()
	_instantiate_level_entries()

func open(p_entry_data: Dictionary, p_call_set: Dictionary) -> void:
	var data: Dictionary = p_entry_data["Abilities"]
	
	_a_Activate_Active.set_pressed(data["Activate"]["Active"])
	_a_Activate.set_visible(data["Activate"]["Active"])
	for child: CallEditorCallMenuAbilitiesActivateEntry in _a_Activate.get_children():
		var ability: String = child.get_ability()
		var pressed: bool = data["Activate"][ability]
		child.set_value_pressed(pressed)
	
	_a_Level_Active.set_pressed(data["Level"]["Active"])
	_a_Level.set_visible(data["Level"]["Active"])
	for child: CallEditorCallMenuAbilitiesLevelEntry in _a_Level.get_children():
		var ability: String = child.get_ability()
		var min_value: float = data["Level"][ability]["Min"]["Value"]
		var min_active: bool = data["Level"][ability]["Min"]["Active"]
		var max_value: float = data["Level"][ability]["Max"]["Value"]
		var max_active: bool = data["Level"][ability]["Max"]["Active"]
		child.set_min_value(min_value)
		child.set_min_active(min_active)
		child.set_min_editable(min_active)
		child.set_max_value(max_value)
		child.set_max_active(max_active)
		child.set_max_editable(max_active)
	
	super(p_entry_data, p_call_set)

func close() -> void:
	var data: Dictionary = _a_entry_data["Abilities"]
	
	data["Activate"]["Active"] = _a_Activate_Active.is_pressed()
	for child: CallEditorCallMenuAbilitiesActivateEntry in _a_Activate.get_children():
		var ability: String = child.get_ability()
		var pressed: bool = child.get_value_pressed()
		data["Activate"][ability] = pressed
	
	data["Level"]["Active"] = _a_Level_Active.is_pressed()
	for child: CallEditorCallMenuAbilitiesLevelEntry in _a_Level.get_children():
		var ability: String = child.get_ability()
		var min_value: float = child.get_min_value()
		var min_active: bool = child.get_min_active()
		var max_value: float = child.get_max_value()
		var max_active: bool = child.get_max_active()
		data["Level"][ability]["Min"]["Value"] = min_value
		data["Level"][ability]["Min"]["Active"] = min_active
		data["Level"][ability]["Max"]["Value"] = max_value
		data["Level"][ability]["Max"]["Active"] = max_active
	
	super()

func _instantiate_activate_entries() -> void:
	for ability: String in _a_ABILITIES:
		var instance: CallEditorCallMenuAbilitiesActivateEntry = _a_Active_Entry_Scene.instantiate()
		var desc_text: String = _a_ABILITY_BASE % ability
		instance.set_desc_text.call_deferred(desc_text)
		instance.set_ability(ability)
		
		_a_Activate.add_child(instance)

func _instantiate_level_entries() -> void:
	for ability: String in _a_ABILITIES:
		var instance: CallEditorCallMenuAbilitiesLevelEntry = _a_Level_Entry_Scene.instantiate()
		var desc_text: String = _a_ABILITY_BASE % ability
		instance.set_desc_text.call_deferred(desc_text)
		instance.set_ability(ability)
		
		_a_Level.add_child(instance)

func _on_Activate_Active_toggled(p_pressed: bool) -> void:
	_a_Activate.set_visible(p_pressed)

func _on_Level_Active_toggled(p_pressed: bool) -> void:
	_a_Level.set_visible(p_pressed)
