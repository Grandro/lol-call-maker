extends ScrollContainer
class_name CallEditorConditionsScrollList

signal add_pressed()
signal delete_pressed()

@onready var _a_HBox: HBoxContainer = get_node("HBox")
@onready var _a_Add: Button = get_node("HBox/VBox/Add")
@onready var _a_Delete: Button = get_node("HBox/VBox/Delete")

func _ready() -> void:
	_a_Add.pressed.connect(_on_Add_pressed)
	_a_Delete.pressed.connect(_on_Delete_pressed)

func add_instance(p_instance: CallEditorEntry) -> void:
	_a_HBox.add_child(p_instance)

func get_last_instance() -> CallEditorEntry:
	var last_idx: int = _a_HBox.get_child_count() - 1
	var instance: CallEditorEntry = _a_HBox.get_child(last_idx)
	
	return instance

func get_instance_count() -> int:
	return _a_HBox.get_child_count() - 1

func _on_Add_pressed() -> void:
	add_pressed.emit()

func _on_Delete_pressed() -> void:
	delete_pressed.emit()
