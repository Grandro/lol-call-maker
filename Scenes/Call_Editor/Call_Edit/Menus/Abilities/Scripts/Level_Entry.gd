extends HBoxContainer
class_name CallEditorCallMenuAbilitiesLevelEntry

@onready var _a_Desc: Label = get_node("Desc")
@onready var _a_Min_Active: CheckBox = get_node("VBox/Min/Active")
@onready var _a_Min_Value: SpinBox = get_node("VBox/Min/Value")
@onready var _a_Max_Active: CheckBox = get_node("VBox/Max/Active")
@onready var _a_Max_Value: SpinBox = get_node("VBox/Max/Value")

var _a_ability: String

func _ready() -> void:
	_a_Min_Active.toggled.connect(_on_Min_Active_toggled)
	_a_Max_Active.toggled.connect(_on_Max_Active_toggled)

func set_desc_text(p_text: String) -> void:
	_a_Desc.set_text(p_text)

func set_min_value(p_value: float) -> void:
	_a_Min_Value.set_value(p_value)

func get_min_value() -> float:
	return _a_Min_Value.get_value()

func set_min_active(p_active: bool) -> void:
	_a_Min_Active.set_pressed(p_active)

func get_min_active() -> bool:
	return _a_Min_Active.is_pressed()

func set_min_editable(p_editable: bool) -> void:
	_a_Min_Value.set_editable(p_editable)

func set_max_value(p_value: float) -> void:
	_a_Max_Value.set_value(p_value)

func get_max_value() -> float:
	return _a_Max_Value.get_value()

func set_max_active(p_active: bool) -> void:
	_a_Max_Active.set_pressed(p_active)

func get_max_active() -> bool:
	return _a_Max_Active.is_pressed()

func set_max_editable(p_editable: bool) -> void:
	_a_Max_Value.set_editable(p_editable)

func set_ability(p_ability: String) -> void:
	_a_ability = p_ability

func get_ability() -> String:
	return _a_ability

func _on_Min_Active_toggled(p_pressed: bool) -> void:
	set_min_editable(p_pressed)

func _on_Max_Active_toggled(p_pressed: bool) -> void:
	set_max_editable(p_pressed)
