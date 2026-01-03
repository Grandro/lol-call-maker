extends VBoxContainer
class_name DebugValueEditTypeDictionary

signal value_changed(p_value: Dictionary)

var _a_Value_Edit_Scene: PackedScene = load("Scenes/Value_Edit/Value_Edit.tscn")

@onready var _a_Select: Button = get_node("Select")
@onready var _a_Value: VBoxContainer = get_node("Value")
@onready var _a_Entries: VBoxContainer = get_node("Value/Entries")
@onready var _a_New_Key: LineEdit = get_node("Value/New_Key/Margin/HBox/Value")
@onready var _a_New_Value_HBox: HBoxContainer = get_node("Value/New_Value/Margin/HBox")
@onready var _a_Add: Button = get_node("Value/Add")

var _a_value: Dictionary = {}
var _a_children_type: String = "Null"
var _a_children_editable: bool = false

var _a_value_edit: DebugValueEdit

func _ready() -> void:
	_a_Select.pressed.connect(_on_Select_pressed)
	_a_Add.pressed.connect(_on_Add_pressed)
	
	_a_value_edit = _a_Value_Edit_Scene.instantiate()
	_a_value_edit.set_type(_a_children_type)
	_a_value_edit.set_editable.call_deferred(_a_children_editable)
	_a_New_Value_HBox.add_child(_a_value_edit)
	
	_close_value()
	set_default_value()

func expand(p_depth: int) -> void:
	_open_value()
	
	if p_depth != -1:
		p_depth -= 1
	if p_depth == 0:
		return
	
	for child: DebugValueEdit in _a_Entries.get_children():
		child.expand(p_depth)

func delete() -> void:
	_clear_value_entries()
	queue_free()

func _open_value() -> void:
	_update_value_entries()
	_a_Value.show()

func _close_value() -> void:
	_clear_value_entries()
	_a_Value.hide()

func _update_value_entries() -> void:
	_clear_value_entries()
	
	for key: Variant in _a_value:
		var value: Variant = _a_value[key]
		var instance: DebugValueEdit = _instantiate_value_edit(key)
		instance.set_value.call_deferred(value)
		_a_Entries.add_child(instance)

func _clear_value_entries() -> void:
	for child: DebugValueEdit in _a_Entries.get_children():
		child.tree_exited.disconnect(_on_Value_Edit_tree_exited)
		_a_Entries.remove_child(child)
		child.queue_free()

func _update_select_text() -> void:
	var size_: int = _a_value.size()
	var text: String = "Dictionary (size %s)" % size_
	_a_Select.set_text(text)

func _instantiate_value_edit(p_key: String) -> DebugValueEdit:
	var instance: DebugValueEdit = _a_Value_Edit_Scene.instantiate()
	instance.value_changed.connect(_on_Value_Edit_value_changed.bind(p_key))
	instance.tree_exited.connect(_on_Value_Edit_tree_exited.bind(p_key))
	instance.set_type(_a_value_edit.get_type())
	instance.set_removable(true)
	instance.set_editable.call_deferred(_a_children_editable)
	instance.set_text.call_deferred(p_key)
	instance.show_text.call_deferred()
	
	return instance

func set_default_value() -> void:
	set_value({})

func set_value(p_value: Dictionary) -> void:
	_a_value = p_value
	_update_select_text()
	
	if _a_Value.is_visible():
		_update_value_entries()

func get_value() -> Dictionary:
	return _a_value.duplicate(true)

func set_editable(p_editable: bool) -> void:
	for child: DebugValueEdit in _a_Entries.get_children():
		child.set_editable(p_editable)
	_a_New_Key.set_editable(p_editable)
	_a_value_edit.set_editable(p_editable)
	_a_Add.set_disabled(!p_editable)

func set_children_type(p_children_type: String) -> void:
	_a_children_type = p_children_type

func set_children_editable(p_children_editable: bool) -> void:
	_a_children_editable = p_children_editable

func _on_Select_pressed() -> void:
	if _a_Value.is_visible():
		_close_value()
	else:
		_open_value()

func _on_Add_pressed() -> void:
	var key: String = _a_New_Key.get_text()
	_a_New_Key.set_text("")
	
	if key.is_empty() || _a_value.has(key):
		return
	
	var value: Variant = _a_value_edit.get_value()
	_a_value[key] = value
	_a_value_edit.set_instance_default_value()
	_update_select_text()
	
	if _a_Value.is_visible():
		_update_value_entries()

func _on_Value_Edit_value_changed(p_value: Variant, p_key: String) -> void:
	_a_value[p_key] = p_value
	value_changed.emit(_a_value)

func _on_Value_Edit_tree_exited(p_key: String) -> void:
	_a_value.erase(p_key)
	_update_select_text()
	
	value_changed.emit(_a_value)
