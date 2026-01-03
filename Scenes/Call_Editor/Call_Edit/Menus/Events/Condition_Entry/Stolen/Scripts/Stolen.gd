extends CallEditorCallMenuEventsConditionEntryKeyEntryBase
class_name CallEditorCallMenuEventsConditionEntryStolen

@onready var _a_Stolen: HBoxContainer = get_node("Stolen")
@onready var _a_Stolen_Active: CheckBox = get_node("Stolen/Active")
@onready var _a_Stolen_Value: CheckBox = get_node("Stolen/Value")

func _ready() -> void:
	super()
	_a_Stolen.hide()

func open() -> void:
	show()

func set_data(p_data: Dictionary) -> void:
	_a_Active.set_pressed(p_data["Active"])
	_a_Stolen_Active.set_pressed(p_data["Stolen"]["Active"])
	_a_Stolen_Value.set_pressed(p_data["Stolen"]["Value"])

func get_data() -> Dictionary:
	var data: Dictionary = {}
	data["Active"] = _a_Active.is_pressed()
	data["Stolen"] = {}
	data["Stolen"]["Active"] = _a_Stolen_Active.is_pressed()
	data["Stolen"]["Value"] = _a_Stolen_Value.is_pressed()
	
	return data

func _on_Select_pressed() -> void:
	_a_Stolen.visible = !_a_Stolen.visible
