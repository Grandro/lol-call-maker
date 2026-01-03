extends CallEditorCallEditMenuBase
class_name CallEditorCallMenuEvents

var _a_Condition_Entry_Scene: PackedScene = preload("res://Scenes/Call_Editor/Call_Edit/Menus/Events/Condition_Entry/Condition_Entry.tscn")

@onready var _a_Conditions: VBoxContainer = get_node("VBox/Scroll/Conditions")
@onready var _a_Add: Button = get_node("VBox/Add")

var _a_call_set: Dictionary

func _ready() -> void:
	_a_Add.pressed.connect(_on_Add_pressed)

func open(p_entry_data: Dictionary, p_call_set: Dictionary) -> void:
	_a_call_set = p_call_set
	
	var data: Array[Dictionary]; data.assign(p_entry_data["Events"])
	for args: Dictionary in data:
		for key: String in args:
			_instantiate_condition_entry(key, args[key])
	
	super(p_entry_data, p_call_set)

func close() -> void:
	var data: Array[Dictionary]; data.assign(_a_entry_data["Events"])
	data.clear()
	
	for child: CallEditorCallMenuEventsConditionEntry in _a_Conditions.get_children():
		var entry_args: Dictionary = {}
		var key: String = child.get_selected_key()
		entry_args[key] = child.get_data()
		
		data.push_back(entry_args)
		child.queue_free()
	
	_a_entry_data["Events"] = data
	
	super()

func _instantiate_condition_entry(p_key: String = "", p_data: Dictionary = {}) -> void:
	var instance: CallEditorCallMenuEventsConditionEntry = _a_Condition_Entry_Scene.instantiate()
	if !p_data.is_empty():
		instance.set_data.call_deferred(p_key, p_data)
	instance.set_map_ID(_a_call_set["Map"]["ID"])
	var allowed_lanes: Dictionary[String, int]; allowed_lanes.assign(_a_call_set["Allowed_Lanes"])
	instance.set_allowed_lanes(allowed_lanes)
	_a_Conditions.add_child(instance)

func _on_Add_pressed() -> void:
	_instantiate_condition_entry()
