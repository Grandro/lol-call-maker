extends CallEditorCallMenuEventsConditionEntryKeyEntryBase
class_name CallEditorCallMenuEventsConditionEntryRecipient

@onready var _a_Lanes: HBoxContainer = get_node("Lanes")
@onready var _a_Lanes_Active: CheckBox = get_node("Lanes/Active")
@onready var _a_Lanes_Value: LanesSelect = get_node("Lanes/Value")
@onready var _a_Name: HBoxContainer = get_node("Name")
@onready var _a_Name_Active: CheckBox = get_node("Name/Active")
@onready var _a_Name_Value: LineEdit = get_node("Name/Value")

func _ready() -> void:
	super()
	_a_Lanes.hide()
	_a_Name.hide()

func open() -> void:
	show()

func set_allowed_lanes(p_allowed_lanes: Dictionary[String, int]) -> void:
	_a_Lanes_Value.set_allowed_lanes(p_allowed_lanes)

func set_data(p_data: Dictionary) -> void:
	_a_Active.set_pressed(p_data["Active"])
	_a_Lanes_Active.set_pressed(p_data["Lanes"]["Active"])
	_a_Lanes_Value.set_data(p_data["Lanes"]["Value"])
	_a_Name_Active.set_pressed(p_data["Name"]["Active"])
	_a_Name_Value.set_text(p_data["Name"]["Value"])

func get_data() -> Dictionary:
	var data: Dictionary = {}
	data["Active"] = _a_Active.is_pressed()
	data["Lanes"] = {}
	data["Lanes"]["Active"] = _a_Lanes_Active.is_pressed()
	data["Lanes"]["Value"] = _a_Lanes_Value.get_data()
	data["Name"] = {}
	data["Name"]["Active"] = _a_Name_Active.is_pressed()
	data["Name"]["Value"] = _a_Name_Value.get_text()
	
	return data

func _on_Select_pressed() -> void:
	_a_Lanes.visible = !_a_Lanes.visible
	_a_Name.visible = !_a_Name.visible
