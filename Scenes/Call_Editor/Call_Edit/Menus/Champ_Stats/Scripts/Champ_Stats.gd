extends CallEditorCallEditMenuBase
class_name CallEditorCallMenuChampStats

var _a_Condition_Entry_Scene: PackedScene = preload("res://Scenes/Call_Editor/Call_Edit/Menus/Champ_Stats/Condition_Entry.tscn")

@onready var _a_Conditions: VBoxContainer = get_node("VBox/Scroll/Conditions")
@onready var _a_Add: Button = get_node("VBox/Add")

func _ready() -> void:
	_a_Add.pressed.connect(_on_Add_pressed)

func open(p_entry_data: Dictionary, p_call_set: Dictionary) -> void:
	var data: Array[Dictionary]; data.assign(p_entry_data["Champ_Stats"])
	for entry_args: Dictionary in data:
		var instance: CallEditorCallMenuChampStatsConditionEntry = _a_Condition_Entry_Scene.instantiate()
		var key: String = entry_args["Key"]
		var type: String = entry_args["Type"]
		instance.select_key.call_deferred(key)
		match type:
			"Float":
				var min_active: bool = entry_args["Min"]["Active"]
				var min_value: float = entry_args["Min"]["Value"]
				var max_active: bool = entry_args["Max"]["Active"]
				var max_value: float = entry_args["Max"]["Value"]
				instance.set_min_active.call_deferred(min_active)
				instance.set_min_value.call_deferred(min_value)
				instance.set_max_active.call_deferred(max_active)
				instance.set_max_value.call_deferred(max_value)
			"Option":
				var value: String = entry_args["Value"]
				instance.select_option.call_deferred(value)
		
		_a_Conditions.add_child(instance)
	
	super(p_entry_data, p_call_set)

func close() -> void:
	var data: Array[Dictionary]; data.assign(_a_entry_data["Champ_Stats"])
	data.clear()
	
	for child: CallEditorCallMenuChampStatsConditionEntry in _a_Conditions.get_children():
		var entry_args: Dictionary = {}
		var type: String = child.get_type()
		entry_args["Key"] = child.get_key()
		entry_args["Type"] = type
		match type:
			"Float":
				entry_args["Min"] = {}
				entry_args["Min"]["Active"] = child.get_min_active()
				entry_args["Min"]["Value"] = child.get_min_value()
				entry_args["Max"] = {}
				entry_args["Max"]["Active"] = child.get_max_active()
				entry_args["Max"]["Value"] = child.get_max_value()
			"Option":
				entry_args["Value"] = child.get_option()
		
		data.push_back(entry_args)
		child.queue_free()
	
	_a_entry_data["Champ_Stats"] = data
	
	super()

func _on_Add_pressed() -> void:
	var instance: CallEditorCallMenuChampStatsConditionEntry = _a_Condition_Entry_Scene.instantiate()
	_a_Conditions.add_child(instance)
