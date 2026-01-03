extends CallEditorCallMenuEventsConditionEntryKeyEntryBase
class_name CallEditorCallMenuEventsConditionEntryTime

@onready var _a_1: VBoxContainer = get_node("1")
@onready var _a_Occur: MinMaxTimeInput = get_node("1/Occur")
@onready var _a_Passed: MinMaxTimeInput = get_node("1/Passed")

func _ready() -> void:
	super()
	_a_1.hide()

func open() -> void:
	show()

func set_data(p_data: Dictionary) -> void:
	_a_Active.set_pressed(p_data["Active"])
	_a_Occur.set_data(p_data["Occur"])
	_a_Passed.set_data(p_data["Passed"])

func get_data() -> Dictionary:
	var data: Dictionary = {}
	data["Active"] = _a_Active.is_pressed()
	data["Occur"] = _a_Occur.get_data()
	data["Passed"] = _a_Passed.get_data()
	
	return data

func _on_Select_pressed() -> void:
	_a_1.visible = !_a_1.visible
