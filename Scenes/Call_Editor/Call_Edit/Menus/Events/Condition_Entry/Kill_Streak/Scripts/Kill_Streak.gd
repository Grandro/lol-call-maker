extends CallEditorCallMenuEventsConditionEntryKeyEntryBase
class_name CallEditorCallMenuEventsConditionEntryKillStreak

@onready var _a_1: VBoxContainer = get_node("1")
@onready var _a_Min_Active: CheckBox = get_node("1/Min/Active")
@onready var _a_Min_Value: SpinBox = get_node("1/Min/Value")
@onready var _a_Max_Active: CheckBox = get_node("1/Max/Active")
@onready var _a_Max_Value: SpinBox = get_node("1/Max/Value")

func _ready() -> void:
	super()
	_a_Min_Value.value_changed.connect(_on_Min_value_changed)
	_a_Max_Value.value_changed.connect(_on_Max_value_changed)
	
	_a_1.hide()

func open() -> void:
	show()

func set_data(p_data: Dictionary) -> void:
	_a_Active.set_pressed(p_data["Active"])
	_a_Min_Active.set_pressed(p_data["Min"]["Active"])
	_a_Min_Value.set_value(p_data["Min"]["Value"])
	_a_Max_Active.set_pressed(p_data["Max"]["Active"])
	_a_Max_Value.set_value(p_data["Max"]["Value"])

func get_data() -> Dictionary:
	var data: Dictionary = {}
	data["Active"] = _a_Active.is_pressed()
	data["Min"] = {}
	data["Min"]["Active"] = _a_Min_Active.is_pressed()
	data["Min"]["Value"] = _a_Min_Value.get_value()
	data["Max"] = {}
	data["Max"]["Active"] = _a_Max_Active.is_pressed()
	data["Max"]["Value"] = _a_Max_Value.get_value()
	
	return data

func _on_Select_pressed() -> void:
	_a_1.visible = !_a_1.visible

func _on_Min_value_changed(p_value: float) -> void:
	var max_value: float = _a_Max_Value.get_value()
	if max_value < p_value:
		_a_Max_Value.set_value(p_value)

func _on_Max_value_changed(p_value: float) -> void:
	var min_value: float = _a_Min_Value.get_value()
	if min_value > p_value:
		_a_Min_Value.set_value(p_value)
