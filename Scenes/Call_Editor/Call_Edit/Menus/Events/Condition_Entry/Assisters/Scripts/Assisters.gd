extends CallEditorCallMenuEventsConditionEntryKeyEntryBase
class_name CallEditorCallMenuEventsConditionEntryAssisters

@onready var _a_Lanes: HBoxContainer = get_node("Lanes")
@onready var _a_Lanes_Active: CheckBox = get_node("Lanes/Active")
@onready var _a_Lanes_Value: LanesSelect = get_node("Lanes/Value")
@onready var _a_Names: HBoxContainer = get_node("Names")
@onready var _a_Names_Active: CheckBox = get_node("Names/Active")
@onready var _a_Names_Value: DebugValueEdit = get_node("Names/Value")

func _ready() -> void:
	super()
	_a_Lanes.hide()
	_a_Names.hide()

func open() -> void:
	show()

func set_allowed_lanes(p_allowed_lanes: Dictionary[String, int]) -> void:
	_a_Lanes_Value.set_allowed_lanes(p_allowed_lanes)

func set_data(p_data: Dictionary) -> void:
	_a_Active.set_pressed(p_data["Active"])
	_a_Lanes_Active.set_pressed(p_data["Lanes"]["Active"])
	_a_Lanes_Value.set_data(p_data["Lanes"]["Value"])
	_a_Names_Active.set_pressed(p_data["Names"]["Active"])
	_a_Names_Value.set_value(p_data["Names"]["Value"])

func get_data() -> Dictionary:
	var data: Dictionary = {}
	data["Active"] = _a_Active.is_pressed()
	data["Lanes"] = {}
	data["Lanes"]["Active"] = _a_Lanes_Active.is_pressed()
	data["Lanes"]["Value"] = _a_Lanes_Value.get_data()
	data["Names"] = {}
	data["Names"]["Active"] = _a_Names_Active.is_pressed()
	data["Names"]["Value"] = _a_Names_Value.get_value()
	
	return data

func _on_Select_pressed() -> void:
	_a_Lanes.visible = !_a_Lanes.visible
	_a_Names.visible = !_a_Names.visible
