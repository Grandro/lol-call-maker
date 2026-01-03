extends HBoxContainer
class_name CallEditorConditionsLaneEntry

signal add_pressed()
signal delete_pressed()

@onready var _a_Icon: TextureRect = get_node("Icon")
@onready var _a_Scroll_List: CallEditorConditionsScrollList = get_node("Scroll_List")

func _ready() -> void:
	_a_Scroll_List.add_pressed.connect(_on_Scroll_List_Add_pressed)
	_a_Scroll_List.delete_pressed.connect(_on_Scroll_List_Delete_pressed)

func set_lane_texture(p_texture: Texture) -> void:
	_a_Icon.set_texture(p_texture)

func add_instance(p_instance: CallEditorEntry) -> void:
	_a_Scroll_List.add_instance(p_instance)

func get_last_instance() -> CallEditorEntry:
	return _a_Scroll_List.get_last_instance()

func get_instance_count() -> int:
	return _a_Scroll_List.get_instance_count()

func _on_Scroll_List_Add_pressed() -> void:
	add_pressed.emit()

func _on_Scroll_List_Delete_pressed() -> void:
	delete_pressed.emit()
