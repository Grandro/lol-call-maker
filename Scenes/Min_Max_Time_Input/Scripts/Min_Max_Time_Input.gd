extends VBoxContainer
class_name MinMaxTimeInput

@export var _e_active_visible: bool = true
@export var _e_min_desc_loc_id: String = "CALL_EDITOR_CALL_EDIT_EVENTS_MIN_TIME_PASSED"
@export var _e_max_desc_loc_id: String = "CALL_EDITOR_CALL_EDIT_EVENTS_MAX_TIME_PASSED"

@onready var _a_Min_Active: CheckBox = get_node("Min/Active")
@onready var _a_Min_Desc: Label = get_node("Min/Desc")
@onready var _a_Min_Hours: SpinBox = get_node("Min/HBox/Hours/Value")
@onready var _a_Min_Minutes: SpinBox = get_node("Min/HBox/Minutes/Value")
@onready var _a_Min_Seconds: SpinBox = get_node("Min/HBox/Seconds/Value")
@onready var _a_Max_Active: CheckBox = get_node("Max/Active")
@onready var _a_Max_Desc: Label = get_node("Max/Desc")
@onready var _a_Max_Hours: SpinBox = get_node("Max/HBox/Hours/Value")
@onready var _a_Max_Minutes: SpinBox = get_node("Max/HBox/Minutes/Value")
@onready var _a_Max_Seconds: SpinBox = get_node("Max/HBox/Seconds/Value")

func _ready() -> void:
	_a_Min_Active.toggled.connect(_on_Min_Active_toggled)
	_a_Min_Hours.value_changed.connect(_on_Min_Hours_value_changed)
	_a_Min_Minutes.value_changed.connect(_on_Min_Minutes_value_changed)
	_a_Min_Seconds.value_changed.connect(_on_Min_Seconds_value_changed)
	_a_Max_Active.toggled.connect(_on_Max_Active_toggled)
	_a_Max_Hours.value_changed.connect(_on_Max_Hours_value_changed)
	_a_Max_Minutes.value_changed.connect(_on_Max_Minutes_value_changed)
	_a_Max_Seconds.value_changed.connect(_on_Max_Seconds_value_changed)
	
	_a_Min_Active.set_visible(_e_active_visible)
	_a_Max_Active.set_visible(_e_active_visible)
	_a_Min_Desc.set_text(tr(_e_min_desc_loc_id))
	_a_Max_Desc.set_text(tr(_e_max_desc_loc_id))

func _is_hours_equal() -> bool:
	var min_hours: float = _a_Min_Hours.get_value()
	var max_hours: float = _a_Max_Hours.get_value()
	var is_equal: bool = min_hours == max_hours
	
	return is_equal

func _is_minutes_equal() -> bool:
	var min_minutes: float = _a_Min_Minutes.get_value()
	var max_minutes: float = _a_Max_Minutes.get_value()
	var is_equal: bool = min_minutes == max_minutes
	
	return is_equal

func _update_min_hours() -> void:
	var min_hours: float = _a_Min_Hours.get_value()
	var max_hours: float = _a_Max_Hours.get_value()
	if max_hours < min_hours:
		_a_Max_Hours.set_value(min_hours)
	
	_update_min_minutes()

func _update_min_minutes() -> void:
	if !_is_hours_equal():
		return
	
	var min_minutes: float = _a_Min_Minutes.get_value()
	var max_minutes: float = _a_Max_Minutes.get_value()
	if max_minutes < min_minutes:
		_a_Max_Minutes.set_value(min_minutes)
	
	_update_min_seconds()

func _update_min_seconds() -> void:
	if !_is_hours_equal():
		return
	if !_is_minutes_equal():
		return
	
	var min_seconds: float = _a_Min_Seconds.get_value()
	var max_seconds: float = _a_Max_Seconds.get_value()
	if max_seconds < min_seconds:
		_a_Max_Seconds.set_value(min_seconds)

func _update_max_hours() -> void:
	var min_hours: float = _a_Min_Hours.get_value()
	var max_hours: float = _a_Max_Hours.get_value()
	if min_hours > max_hours:
		_a_Min_Hours.set_value(max_hours)
	
	_update_max_minutes()

func _update_max_minutes() -> void:
	if !_is_hours_equal():
		return
	
	var min_minutes: float = _a_Min_Minutes.get_value()
	var max_minutes: float = _a_Max_Minutes.get_value()
	if min_minutes > max_minutes:
		_a_Min_Minutes.set_value(max_minutes)
	
	_update_max_seconds()

func _update_max_seconds() -> void:
	if !_is_hours_equal():
		return
	if !_is_minutes_equal():
		return
	
	var min_seconds: float = _a_Min_Seconds.get_value()
	var max_seconds: float = _a_Max_Seconds.get_value()
	if min_seconds > max_seconds:
		_a_Min_Seconds.set_value(max_seconds)

func _update_min_active(p_active: bool) -> void:
	_a_Min_Hours.set_editable(p_active)
	_a_Min_Minutes.set_editable(p_active)
	_a_Min_Seconds.set_editable(p_active)

func _update_max_active(p_active: bool) -> void:
	_a_Max_Hours.set_editable(p_active)
	_a_Max_Minutes.set_editable(p_active)
	_a_Max_Seconds.set_editable(p_active)

func set_min_active_pressed(p_pressed: bool) -> void:
	_a_Min_Active.set_pressed(p_pressed)
	_update_min_active(p_pressed)

func is_min_active_pressed() -> bool:
	return _a_Min_Active.is_pressed()

func set_min_hours(p_value: float) -> void:
	_a_Min_Hours.set_value(p_value)

func get_min_hours():
	return _a_Min_Hours.get_value()

func set_min_minutes(p_value: float) -> void:
	_a_Min_Minutes.set_value(p_value)

func get_min_minutes():
	return _a_Min_Minutes.get_value()

func set_min_seconds(p_value: float) -> void:
	_a_Min_Seconds.set_value(p_value)

func get_min_seconds():
	return _a_Min_Seconds.get_value()

func set_max_active_pressed(p_pressed: bool) -> void:
	_a_Max_Active.set_pressed(p_pressed)
	_update_max_active(p_pressed)

func is_max_active_pressed() -> bool:
	return _a_Max_Active.is_pressed()

func set_max_hours(p_value: float) -> void:
	_a_Max_Hours.set_value(p_value)

func get_max_hours():
	return _a_Max_Hours.get_value()

func set_max_minutes(p_value: float) -> void:
	_a_Max_Minutes.set_value(p_value)

func get_max_minutes():
	return _a_Max_Minutes.get_value()

func set_max_seconds(p_value: float) -> void:
	_a_Max_Seconds.set_value(p_value)

func get_max_seconds():
	return _a_Max_Seconds.get_value()

func set_data(p_data: Dictionary) -> void:
	var min_time: Array[int] = Global.seconds_to_time_hours(p_data["Min"]["Value"])
	var max_time: Array[int] = Global.seconds_to_time_hours(p_data["Max"]["Value"])
	set_min_active_pressed(p_data["Min"]["Active"])
	_a_Min_Hours.set_value(min_time[0])
	_a_Min_Minutes.set_value(min_time[1])
	_a_Min_Seconds.set_value(min_time[2])
	set_max_active_pressed(p_data["Max"]["Active"])
	_a_Max_Hours.set_value(max_time[0])
	_a_Max_Minutes.set_value(max_time[1])
	_a_Max_Seconds.set_value(max_time[2])

func get_data() -> Dictionary:
	var data: Dictionary = {}
	var min_hours: int = int(_a_Min_Hours.get_value())
	var min_minutes: int = int(_a_Min_Minutes.get_value())
	var min_seconds: int = int(_a_Min_Seconds.get_value())
	var max_hours: int = int(_a_Max_Hours.get_value())
	var max_minutes: int = int(_a_Max_Minutes.get_value())
	var max_seconds: int = int(_a_Max_Seconds.get_value())
	data["Min"] = {}
	data["Min"]["Active"] = _a_Min_Active.is_pressed()
	data["Min"]["Value"] = Global.time_to_seconds(min_hours, min_minutes, min_seconds)
	data["Max"] = {}
	data["Max"]["Active"] = _a_Max_Active.is_pressed()
	data["Max"]["Value"] = Global.time_to_seconds(max_hours, max_minutes, max_seconds)
	
	return data

func _on_Min_Active_toggled(p_toggled: bool) -> void:
	_update_min_active(p_toggled)

func _on_Min_Hours_value_changed(_p_value: float) -> void:
	_update_min_hours()

func _on_Min_Minutes_value_changed(_p_value: float) -> void:
	_update_min_minutes()

func _on_Min_Seconds_value_changed(_p_value: float) -> void:
	_update_min_seconds()

func _on_Max_Active_toggled(p_toggled: bool) -> void:
	_update_max_active(p_toggled)

func _on_Max_Hours_value_changed(_p_value: float) -> void:
	_update_max_hours()

func _on_Max_Minutes_value_changed(_p_value: float) -> void:
	_update_max_minutes()

func _on_Max_Seconds_value_changed(_p_value: float) -> void:
	_update_max_seconds()
