extends PanelContainer
class_name DebugValueEditTypeBool

signal value_changed(p_value: bool)

@onready var _a_Value: CheckBox = get_node("Value")

func _ready() -> void:
	_a_Value.toggled.connect(_on_Value_toggled)
	
	set_default_value()

func expand(_p_depth: int) -> void:
	pass

func delete() -> void:
	queue_free()

func set_default_value() -> void:
	set_value(false)

func set_value(p_value: bool) -> void:
	_a_Value.set_pressed(p_value)

func get_value() -> bool:
	return _a_Value.is_pressed()

func set_editable(p_editable: bool) -> void:
	_a_Value.set_disabled(!p_editable)

func _on_Value_toggled(p_toggled: bool) -> void:
	value_changed.emit(p_toggled)
