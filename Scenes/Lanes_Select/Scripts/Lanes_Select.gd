extends ScrollContainer
class_name LanesSelect

signal lane_instantiated(p_lane: String)
signal lanes_amount_changed()

@export var _e_show_player_count: bool = true

var _a_Lane_Entry_Scene: PackedScene = preload("res://Scenes/Lanes_Select/Lane_Entry.tscn")

@onready var _a_Add: Button = get_node("HBox/Add")
@onready var _a_Lanes: HBoxContainer = get_node("HBox/Lanes")
@onready var _a_Selector: LanesSelectSelector = get_node("Selector")

var _a_lanes_data: Dictionary
var _a_allowed_lanes: Dictionary[String, int]
var _a_lanes: Dictionary[String, CallEditorCallMenuLanesLaneEntry] = {}

func _ready() -> void:
	_a_Add.pressed.connect(_on_Add_pressed)
	_a_Selector.lane_selected.connect(_on_Selector_lane_selected)
	
	_a_lanes_data = Databases.get_data("Lanes")

func delete_lane(p_lane: String) -> void:
	var instance: CallEditorCallMenuLanesLaneEntry = _a_lanes[p_lane]
	_a_lanes.erase(p_lane)
	_a_Lanes.remove_child(instance)
	instance.queue_free()

func delete_lanes() -> void:
	_a_lanes.clear()
	for child: CallEditorCallMenuLanesLaneEntry in _a_Lanes.get_children():
		_a_Lanes.remove_child(child)
		child.queue_free()
	
	lanes_amount_changed.emit()

func _instantiate_lane(p_lane: String, p_player_count: int) -> void:
	var player_count_max: int = _a_allowed_lanes[p_lane]
	var instance: CallEditorCallMenuLanesLaneEntry = _a_Lane_Entry_Scene.instantiate()
	instance.delete_pressed.connect(_on_Lane_Entry_delete_pressed.bind(instance))
	instance.set_name(p_lane)
	instance.set_player_count_max.call_deferred(player_count_max)
	instance.set_player_count.call_deferred(p_player_count)
	instance.set_player_count_visible.call_deferred(_e_show_player_count)
	instance.set_lane.call_deferred(p_lane)
	
	_a_lanes[p_lane] = instance
	_a_Lanes.add_child(instance)
	
	var lane_data: LaneData
	if p_lane == "Lane":
		lane_data = _a_lanes_data["Fill"]
	else:
		lane_data = _a_lanes_data[p_lane]
	var lane_name: String = lane_data.get_name_()
	Cache_Handler.get_pos_icon(lane_name, _CB_Cache_Handler_Pos_Icon.bind(instance))
	
	lane_instantiated.emit(p_lane)
	lanes_amount_changed.emit()

func set_allowed_lanes(p_allowed_lanes: Dictionary[String, int]) -> void:
	_a_allowed_lanes = p_allowed_lanes

func get_lanes_amount() -> int:
	return _a_Lanes.get_child_count()

func has_lane(p_lane: String) -> bool:
	return _a_lanes.has(p_lane)

func set_data(p_data: Dictionary) -> void:
	var lanes: Dictionary[String, int]; lanes.assign(p_data["Lanes"])
	for lane: String in lanes:
		if !_a_allowed_lanes.has(lane):
			continue
		var player_count: int = lanes[lane]
		_instantiate_lane(lane, player_count)

func get_data() -> Dictionary:
	var data: Dictionary = {}
	data["Lanes"] = {}
	for child: CallEditorCallMenuLanesLaneEntry in _a_Lanes.get_children():
		var lane: String = child.get_lane()
		data["Lanes"][lane] = child.get_player_count()
	
	return data

func _on_Add_pressed() -> void:
	var existing_lanes: Array[String] = []
	for child: CallEditorCallMenuLanesLaneEntry in _a_Lanes.get_children():
		var lane: String = child.get_lane()
		existing_lanes.push_back(lane)
	
	var avail_lanes: Array[String] = []
	for lane: String in _a_allowed_lanes:
		if !existing_lanes.has(lane):
			avail_lanes.push_back(lane)
	
	_a_Selector.open(avail_lanes)

func _on_Selector_lane_selected(p_lane: String) -> void:
	_instantiate_lane(p_lane, 1)

func _on_Lane_Entry_delete_pressed(p_instance: CallEditorCallMenuLanesLaneEntry) -> void:
	var lane: String = p_instance.get_lane()
	_a_lanes.erase(lane)
	_a_Lanes.remove_child(p_instance)
	p_instance.queue_free()
	lanes_amount_changed.emit()

func _CB_Cache_Handler_Pos_Icon(p_texture: Texture, p_instance: CallEditorCallMenuLanesLaneEntry) -> void:
	p_instance.set_texture(p_texture)
