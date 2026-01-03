extends Popup
class_name LanesSelectSelector

signal lane_selected(p_lane: String)

var _a_Lane_Entry_Scene: PackedScene = preload("res://Scenes/Lanes_Select/Selector/Lane_Entry.tscn")

@onready var _a_Lanes: VBoxContainer = get_node("Panel/Scroll/VBox/Lanes")

func _ready() -> void:
	popup_hide.connect(_on_popup_hide)

func open(p_lanes: Array[String]) -> void:
	_instantiate_lanes(p_lanes)
	popup_centered(Vector2(480, 688))

func _instantiate_lanes(p_lanes: Array[String]) -> void:
	for lane: String in p_lanes:
		var lane_name: String = tr(lane.to_upper())
		var instance: LanesSelectSelectorLaneEntry = _a_Lane_Entry_Scene.instantiate()
		instance.pressed.connect(_on_Lane_Entry_pressed.bind(instance))
		instance.set_text(lane_name)
		instance.set_lane(lane)
		
		_a_Lanes.add_child(instance)

func _delete_lanes() -> void:
	for child: LanesSelectSelectorLaneEntry in _a_Lanes.get_children():
		child.queue_free()

func _on_popup_hide() -> void:
	_delete_lanes()

func _on_Lane_Entry_pressed(p_instance: LanesSelectSelectorLaneEntry) -> void:
	var lane: String = p_instance.get_lane()
	lane_selected.emit(lane)
	hide()
