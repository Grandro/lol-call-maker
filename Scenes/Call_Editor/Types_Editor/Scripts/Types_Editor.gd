extends VBoxContainer
class_name CallEditorTypesEditor

signal entry_active_pressed(p_type: String, p_pressed: bool)
signal entry_text_changed(p_last_text: String, p_text: String)
signal entry_deleted(p_type: String)
signal closed()

@export var _e_active_visible: bool = true
@export var _e_return_visible: bool = false

var _a_Entry_Scene: PackedScene = preload("res://Scenes/Call_Editor/Types_Editor/Entry.tscn")

@onready var _a_Return: Button = get_node("Return")
@onready var _a_Entries: VBoxContainer = get_node("Scroll/VBox/Entries")
@onready var _a_Add: Button = get_node("Scroll/VBox/Add")

func _ready() -> void:
	_a_Return.pressed.connect(_on_Return_pressed)
	_a_Add.pressed.connect(_on_Add_pressed)
	
	hide()

func open(p_set_types: Array[String], p_call_types: Array[String] = []) -> void:
	_a_Return.set_visible(_e_return_visible)
	_instantiate_entries(p_set_types, p_call_types)
	
	show()

func _close() -> void:
	hide()
	closed.emit()

func _instantiate_entries(p_set_types: Array[String], p_call_types: Array[String]) -> void:
	for child: CallEditorTypesEditorEntry in _a_Entries.get_children():
		child.queue_free()
	
	for type: String in p_set_types:
		var active: bool = p_call_types.has(type)
		_instantiate_entry(active, type)

func _instantiate_entry(p_active: bool, p_type: String = "") -> void:
	var instance: CallEditorTypesEditorEntry = _a_Entry_Scene.instantiate()
	instance.active_pressed.connect(_on_Entry_active_pressed)
	instance.text_changed.connect(_on_Entry_text_changed)
	instance.delete_pressed.connect(_on_Entry_delete_pressed.bind(instance))
	instance.set_text.call_deferred(p_type)
	instance.set_last_text(p_type)
	
	if _e_active_visible:
		instance.set_active_pressed.call_deferred(p_active)
	else:
		instance.hide_active.call_deferred()
	
	_a_Entries.add_child(instance)

func _on_Entry_active_pressed(p_type: String, p_pressed: bool) -> void:
	entry_active_pressed.emit(p_type, p_pressed)

func _on_Entry_text_changed(p_last_text: String, p_text: String) -> void:
	entry_text_changed.emit(p_last_text, p_text)

func _on_Entry_delete_pressed(p_type: String, p_instance: CallEditorTypesEditorEntry) -> void:
	p_instance.queue_free()
	entry_deleted.emit(p_type)

func _on_Add_pressed() -> void:
	_instantiate_entry(false)

func _on_Return_pressed() -> void:
	_close()
