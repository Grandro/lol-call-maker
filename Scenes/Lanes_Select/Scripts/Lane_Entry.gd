extends PanelContainer
class_name CallEditorCallMenuLanesLaneEntry

signal delete_pressed()

@onready var _a_Name: Label = get_node("HBox/VBox/Name")
@onready var _a_Icon: TextureRect = get_node("HBox/VBox/Icon")
@onready var _a_Player_Count_VBox: VBoxContainer = get_node("HBox/Player_Count")
@onready var _a_Player_Count: SpinBox = get_node("HBox/Player_Count/Value")
@onready var _a_Delete: TextureButton = get_node("HBox/Delete")

var _a_lane: String

func _ready() -> void:
	_a_Delete.pressed.connect(_on_Delete_pressed)

func set_texture(p_texture: Texture) -> void:
	_a_Icon.set_texture(p_texture)

func set_player_count_max(p_player_count_max: int) -> void:
	_a_Player_Count.set_max(p_player_count_max)

func set_player_count(p_player_count: int) -> void:
	_a_Player_Count.set_value_no_signal(p_player_count)

func get_player_count() -> int:
	return int(_a_Player_Count.get_value())

func set_player_count_visible(p_player_count_visible: bool) -> void:
	_a_Player_Count_VBox.set_visible(p_player_count_visible)

func set_lane(p_lane: String) -> void:
	_a_lane = p_lane
	_a_Name.set_text(tr(p_lane.to_upper()))

func get_lane() -> String:
	return _a_lane

func _on_Delete_pressed() -> void:
	delete_pressed.emit()
