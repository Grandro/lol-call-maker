extends CallEditorCallEditMenuBase
class_name CallEditorCallMenuScore

@onready var _a_Kills_Active: CheckBox = get_node("VBox/Scroll/VBox/Kills/0/Active")
@onready var _a_Kills_Select: Button = get_node("VBox/Scroll/VBox/Kills/0/Select")
@onready var _a_Kills_1: VBoxContainer = get_node("VBox/Scroll/VBox/Kills/1")
@onready var _a_Kills_Min_Active: CheckBox = get_node("VBox/Scroll/VBox/Kills/1/Min/Active")
@onready var _a_Kills_Min_Value: SpinBox = get_node("VBox/Scroll/VBox/Kills/1/Min/Value")
@onready var _a_Kills_Max_Active: CheckBox = get_node("VBox/Scroll/VBox/Kills/1/Max/Active")
@onready var _a_Kills_Max_Value: SpinBox = get_node("VBox/Scroll/VBox/Kills/1/Max/Value")
@onready var _a_Deaths_Active: CheckBox = get_node("VBox/Scroll/VBox/Deaths/0/Active")
@onready var _a_Deaths_Select: Button = get_node("VBox/Scroll/VBox/Deaths/0/Select")
@onready var _a_Deaths_1: VBoxContainer = get_node("VBox/Scroll/VBox/Deaths/1")
@onready var _a_Deaths_Min_Active: CheckBox = get_node("VBox/Scroll/VBox/Deaths/1/Min/Active")
@onready var _a_Deaths_Min_Value: SpinBox = get_node("VBox/Scroll/VBox/Deaths/1/Min/Value")
@onready var _a_Deaths_Max_Active: CheckBox = get_node("VBox/Scroll/VBox/Deaths/1/Max/Active")
@onready var _a_Deaths_Max_Value: SpinBox = get_node("VBox/Scroll/VBox/Deaths/1/Max/Value")
@onready var _a_Assists_Active: CheckBox = get_node("VBox/Scroll/VBox/Assists/0/Active")
@onready var _a_Assists_Select: Button = get_node("VBox/Scroll/VBox/Assists/0/Select")
@onready var _a_Assists_1: VBoxContainer = get_node("VBox/Scroll/VBox/Assists/1")
@onready var _a_Assists_Min_Active: CheckBox = get_node("VBox/Scroll/VBox/Assists/1/Min/Active")
@onready var _a_Assists_Min_Value: SpinBox = get_node("VBox/Scroll/VBox/Assists/1/Min/Value")
@onready var _a_Assists_Max_Active: CheckBox = get_node("VBox/Scroll/VBox/Assists/1/Max/Active")
@onready var _a_Assists_Max_Value: SpinBox = get_node("VBox/Scroll/VBox/Assists/1/Max/Value")
@onready var _a_Creep_Score_Active: CheckBox = get_node("VBox/Scroll/VBox/Creep_Score/0/Active")
@onready var _a_Creep_Score_Select: Button = get_node("VBox/Scroll/VBox/Creep_Score/0/Select")
@onready var _a_Creep_Score_1: VBoxContainer = get_node("VBox/Scroll/VBox/Creep_Score/1")
@onready var _a_Creep_Score_Min_Active: CheckBox = get_node("VBox/Scroll/VBox/Creep_Score/1/Min/Active")
@onready var _a_Creep_Score_Min_Value: SpinBox = get_node("VBox/Scroll/VBox/Creep_Score/1/Min/Value")
@onready var _a_Creep_Score_Max_Active: CheckBox = get_node("VBox/Scroll/VBox/Creep_Score/1/Max/Active")
@onready var _a_Creep_Score_Max_Value: SpinBox = get_node("VBox/Scroll/VBox/Creep_Score/1/Max/Value")
@onready var _a_Ward_Score_Active: CheckBox = get_node("VBox/Scroll/VBox/Ward_Score/0/Active")
@onready var _a_Ward_Score_Select: Button = get_node("VBox/Scroll/VBox/Ward_Score/0/Select")
@onready var _a_Ward_Score_1: VBoxContainer = get_node("VBox/Scroll/VBox/Ward_Score/1")
@onready var _a_Ward_Score_Min_Active: CheckBox = get_node("VBox/Scroll/VBox/Ward_Score/1/Min/Active")
@onready var _a_Ward_Score_Min_Value: SpinBox = get_node("VBox/Scroll/VBox/Ward_Score/1/Min/Value")
@onready var _a_Ward_Score_Max_Active: CheckBox = get_node("VBox/Scroll/VBox/Ward_Score/1/Max/Active")
@onready var _a_Ward_Score_Max_Value: SpinBox = get_node("VBox/Scroll/VBox/Ward_Score/1/Max/Value")

func _ready() -> void:
	_a_Kills_Select.pressed.connect(_on_Kills_Select_pressed)
	_a_Kills_Min_Value.value_changed.connect(_on_Kills_Min_value_changed)
	_a_Kills_Max_Value.value_changed.connect(_on_Kills_Max_value_changed)
	_a_Deaths_Select.pressed.connect(_on_Deaths_Select_pressed)
	_a_Deaths_Min_Value.value_changed.connect(_on_Deaths_Min_value_changed)
	_a_Deaths_Max_Value.value_changed.connect(_on_Deaths_Max_value_changed)
	_a_Assists_Select.pressed.connect(_on_Assists_Select_pressed)
	_a_Assists_Min_Value.value_changed.connect(_on_Assists_Min_value_changed)
	_a_Assists_Max_Value.value_changed.connect(_on_Assists_Max_value_changed)
	_a_Creep_Score_Select.pressed.connect(_on_Creep_Score_Select_pressed)
	_a_Creep_Score_Min_Value.value_changed.connect(_on_Creep_Score_Min_value_changed)
	_a_Creep_Score_Max_Value.value_changed.connect(_on_Creep_Score_Max_value_changed)
	_a_Ward_Score_Select.pressed.connect(_on_Ward_Score_Select_pressed)
	_a_Ward_Score_Min_Value.value_changed.connect(_on_Ward_Score_Min_value_changed)
	_a_Ward_Score_Max_Value.value_changed.connect(_on_Ward_Score_Max_value_changed)
	
	_a_Kills_1.hide()
	_a_Deaths_1.hide()
	_a_Assists_1.hide()
	_a_Creep_Score_1.hide()
	_a_Ward_Score_1.hide()

func open(p_entry_data: Dictionary, p_call_set: Dictionary) -> void:
	var data: Dictionary = p_entry_data["Score"]
	
	_a_Kills_Active.set_pressed(data["Kills"]["Active"])
	_a_Kills_Min_Active.set_pressed(data["Kills"]["Min"]["Active"])
	_a_Kills_Min_Value.set_value(data["Kills"]["Min"]["Value"])
	_a_Kills_Max_Active.set_pressed(data["Kills"]["Max"]["Active"])
	_a_Kills_Max_Value.set_value(data["Kills"]["Max"]["Value"])
	
	_a_Deaths_Active.set_pressed(data["Deaths"]["Active"])
	_a_Deaths_Min_Active.set_pressed(data["Deaths"]["Min"]["Active"])
	_a_Deaths_Min_Value.set_value(data["Deaths"]["Min"]["Value"])
	_a_Deaths_Max_Active.set_pressed(data["Deaths"]["Max"]["Active"])
	_a_Deaths_Max_Value.set_value(data["Deaths"]["Max"]["Value"])
	
	_a_Assists_Active.set_pressed(data["Assists"]["Active"])
	_a_Assists_Min_Active.set_pressed(data["Assists"]["Min"]["Active"])
	_a_Assists_Min_Value.set_value(data["Assists"]["Min"]["Value"])
	_a_Assists_Max_Active.set_pressed(data["Assists"]["Max"]["Active"])
	_a_Assists_Max_Value.set_value(data["Assists"]["Max"]["Value"])
	
	_a_Creep_Score_Active.set_pressed(data["Creep_Score"]["Active"])
	_a_Creep_Score_Min_Active.set_pressed(data["Creep_Score"]["Min"]["Active"])
	_a_Creep_Score_Min_Value.set_value(data["Creep_Score"]["Min"]["Value"])
	_a_Creep_Score_Max_Active.set_pressed(data["Creep_Score"]["Max"]["Active"])
	_a_Creep_Score_Max_Value.set_value(data["Creep_Score"]["Max"]["Value"])
	
	_a_Ward_Score_Active.set_pressed(data["Ward_Score"]["Active"])
	_a_Ward_Score_Min_Active.set_pressed(data["Ward_Score"]["Min"]["Active"])
	_a_Ward_Score_Min_Value.set_value(data["Ward_Score"]["Min"]["Value"])
	_a_Ward_Score_Max_Active.set_pressed(data["Ward_Score"]["Max"]["Active"])
	_a_Ward_Score_Max_Value.set_value(data["Ward_Score"]["Max"]["Value"])
	
	super(p_entry_data, p_call_set)

func close() -> void:
	var data: Dictionary = _a_entry_data["Score"]
	
	data["Kills"]["Active"] = _a_Kills_Active.is_pressed()
	data["Kills"]["Min"]["Active"] = _a_Kills_Min_Active.is_pressed()
	data["Kills"]["Min"]["Value"] = _a_Kills_Min_Value.get_value()
	data["Kills"]["Max"]["Active"] = _a_Kills_Max_Active.is_pressed()
	data["Kills"]["Max"]["Value"] = _a_Kills_Max_Value.get_value()
	
	data["Deaths"]["Active"] = _a_Deaths_Active.is_pressed()
	data["Deaths"]["Min"]["Active"] = _a_Deaths_Min_Active.is_pressed()
	data["Deaths"]["Min"]["Value"] = _a_Deaths_Min_Value.get_value()
	data["Deaths"]["Max"]["Active"] = _a_Deaths_Max_Active.is_pressed()
	data["Deaths"]["Max"]["Value"] = _a_Deaths_Max_Value.get_value()
	
	data["Assists"]["Active"] = _a_Assists_Active.is_pressed()
	data["Assists"]["Min"]["Active"] = _a_Assists_Min_Active.is_pressed()
	data["Assists"]["Min"]["Value"] = _a_Assists_Min_Value.get_value()
	data["Assists"]["Max"]["Active"] = _a_Assists_Max_Active.is_pressed()
	data["Assists"]["Max"]["Value"] = _a_Assists_Max_Value.get_value()
	
	data["Creep_Score"]["Active"] = _a_Creep_Score_Active.is_pressed()
	data["Creep_Score"]["Min"]["Active"] = _a_Creep_Score_Min_Active.is_pressed()
	data["Creep_Score"]["Min"]["Value"] = _a_Creep_Score_Min_Value.get_value()
	data["Creep_Score"]["Max"]["Active"] = _a_Creep_Score_Max_Active.is_pressed()
	data["Creep_Score"]["Max"]["Value"] = _a_Creep_Score_Max_Value.get_value()
	
	data["Ward_Score"]["Active"] = _a_Ward_Score_Active.is_pressed()
	data["Ward_Score"]["Min"]["Active"] = _a_Ward_Score_Min_Active.is_pressed()
	data["Ward_Score"]["Min"]["Value"] = _a_Ward_Score_Min_Value.get_value()
	data["Ward_Score"]["Max"]["Active"] = _a_Ward_Score_Max_Active.is_pressed()
	data["Ward_Score"]["Max"]["Value"] = _a_Ward_Score_Max_Value.get_value()
	
	super()

func _on_Kills_Select_pressed() -> void:
	_a_Kills_1.visible = !_a_Kills_1.visible

func _on_Kills_Min_value_changed(p_value: float) -> void:
	var max_value: float = _a_Kills_Max_Value.get_value()
	if max_value < p_value:
		_a_Kills_Max_Value.set_value(p_value)

func _on_Kills_Max_value_changed(p_value: float) -> void:
	var min_value: float = _a_Kills_Min_Value.get_value()
	if min_value > p_value:
		_a_Kills_Min_Value.set_value(p_value)

func _on_Deaths_Select_pressed() -> void:
	_a_Deaths_1.visible = !_a_Deaths_1.visible

func _on_Deaths_Min_value_changed(p_value: float) -> void:
	var max_value: float = _a_Deaths_Max_Value.get_value()
	if max_value < p_value:
		_a_Deaths_Max_Value.set_value(p_value)

func _on_Deaths_Max_value_changed(p_value: float) -> void:
	var min_value: float = _a_Deaths_Min_Value.get_value()
	if min_value > p_value:
		_a_Deaths_Min_Value.set_value(p_value)

func _on_Assists_Select_pressed() -> void:
	_a_Assists_1.visible = !_a_Assists_1.visible

func _on_Assists_Min_value_changed(p_value: float) -> void:
	var max_value: float = _a_Assists_Max_Value.get_value()
	if max_value < p_value:
		_a_Assists_Max_Value.set_value(p_value)

func _on_Assists_Max_value_changed(p_value: float) -> void:
	var min_value: float = _a_Assists_Min_Value.get_value()
	if min_value > p_value:
		_a_Assists_Min_Value.set_value(p_value)

func _on_Creep_Score_Select_pressed() -> void:
	_a_Creep_Score_1.visible = !_a_Creep_Score_1.visible

func _on_Creep_Score_Min_value_changed(p_value: float) -> void:
	var max_value: float = _a_Creep_Score_Max_Value.get_value()
	if max_value < p_value:
		_a_Creep_Score_Max_Value.set_value(p_value)

func _on_Creep_Score_Max_value_changed(p_value: float) -> void:
	var min_value: float = _a_Creep_Score_Min_Value.get_value()
	if min_value > p_value:
		_a_Creep_Score_Min_Value.set_value(p_value)

func _on_Ward_Score_Select_pressed() -> void:
	_a_Ward_Score_1.visible = !_a_Ward_Score_1.visible

func _on_Ward_Score_Min_value_changed(p_value: float) -> void:
	var max_value: float = _a_Ward_Score_Max_Value.get_value()
	if max_value < p_value:
		_a_Ward_Score_Max_Value.set_value(p_value)

func _on_Ward_Score_Max_value_changed(p_value: float) -> void:
	var min_value: float = _a_Ward_Score_Min_Value.get_value()
	if min_value > p_value:
		_a_Ward_Score_Min_Value.set_value(p_value)
