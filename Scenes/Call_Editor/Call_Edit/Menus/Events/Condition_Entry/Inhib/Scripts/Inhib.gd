extends CallEditorCallMenuEventsConditionEntryKeyEntryBase
class_name CallEditorCallMenuEventsConditionEntryInhib

var a_Inhib_Entry_Scene: PackedScene = preload("res://Scenes/Call_Editor/Call_Edit/Menus/Events/Condition_Entry/Inhib/Inhib_Entry.tscn")

@onready var _a_Position: HBoxContainer = get_node("Position")
@onready var _a_Position_Active: CheckBox = get_node("Position/Active")
@onready var _a_Position_Select: Button = get_node("Position/Select")
@onready var _a_Inhibs: VBoxContainer = get_node("Inhibs")
@onready var _a_Inhib_Select: InhibSelect = get_node("Canvas/Inhib_Select")

var _a_map_ID: String = ""
var _a_selected: Array[String] = []

func _ready() -> void:
	super()
	_a_Position_Select.pressed.connect(_on_Position_Select_pressed)
	_a_Inhib_Select.ok_pressed.connect(_on_Inhib_Select_ok_pressed)
	
	_a_Position.hide()
	_a_Inhibs.hide()
	_a_Inhib_Select.hide()

func open() -> void:
	show()

func _update_inhibs(p_selected: Array[String]) -> void:
	for child: CallEditorCallMenuEventsConditionEntryInhibEntry in _a_Inhibs.get_children():
		child.queue_free()
	
	for selected: String in p_selected:
		var instance: CallEditorCallMenuEventsConditionEntryInhibEntry = a_Inhib_Entry_Scene.instantiate()
		instance.set_desc.call_deferred(selected)
		
		_a_Inhibs.add_child(instance)
	
	_a_selected = p_selected

func set_map_ID(p_map_ID: String) -> void:
	_a_map_ID = p_map_ID

func set_data(p_data: Dictionary) -> void:
	_a_Active.set_pressed(p_data["Active"])
	_a_Position_Active.set_pressed(p_data["Position"]["Active"])
	
	var selected: Array[String] = p_data["Position"]["Inhibs"]
	_a_Inhib_Select.update_selected(selected, _a_map_ID)
	_update_inhibs(selected)

func get_data() -> Dictionary:
	var data: Dictionary = {}
	data["Active"] = _a_Active.is_pressed()
	data["Position"] = {}
	data["Position"]["Active"] = _a_Position_Active.is_pressed()
	data["Position"]["Inhibs"] = _a_selected
	
	return data

func _on_Select_pressed() -> void:
	_a_Position.visible = !_a_Position.visible
	_a_Inhibs.visible = !_a_Inhibs.visible

func _on_Position_Select_pressed() -> void:
	_a_Inhib_Select.open(_a_map_ID)

func _on_Inhib_Select_ok_pressed(p_selected: Array[String]) -> void:
	_update_inhibs(p_selected)
