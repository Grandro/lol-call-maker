extends Node
class_name MainPeersPeerEntry

signal self_peer_created()
signal property_changed(p_property: String, p_value: Variant)

var _a_id: int

var _a_s_game_name: String
var _a_s_tag_line: String
var _a_s_level: int
var _a_s_profile_icon_id: int

func _ready() -> void:
	if _a_id == multiplayer.get_unique_id():
		self_peer_created.emit()

@rpc("any_peer")
func property_change(_p_property: String, _p_value: Variant) -> void:
	pass

func set_id(p_id: int) -> void:
	_a_id = p_id

func get_id() -> int:
	return _a_id

@rpc("any_peer")
func set_s_game_name(p_s_game_name: String) -> void:
	_a_s_game_name = p_s_game_name
	property_changed.emit("s_game_name", p_s_game_name)

func get_s_game_name() -> String:
	return _a_s_game_name

@rpc("any_peer")
func set_s_tag_line(p_s_tag_line: String) -> void:
	_a_s_tag_line = p_s_tag_line
	property_changed.emit("s_tag_line", p_s_tag_line)

func get_s_tag_line() -> String:
	return _a_s_tag_line

@rpc("any_peer")
func set_s_level(p_s_level: int) -> void:
	_a_s_level = p_s_level
	property_changed.emit("s_level", p_s_level)

func get_s_level() -> int:
	return _a_s_level

@rpc("any_peer")
func set_s_profile_icon_id(p_s_profile_icon_id: int) -> void:
	_a_s_profile_icon_id = p_s_profile_icon_id
	property_changed.emit("s_profile_icon_id", p_s_profile_icon_id)

func get_s_profile_icon_id() -> int:
	return _a_s_profile_icon_id

func get_data() -> Dictionary:
	var data: Dictionary = {}
	data["S_Game_Name"] = _a_s_game_name
	data["S_Tag_Line"] = _a_s_tag_line
	data["S_Level"] = get_s_level()
	data["S_Profile_Icon_ID"] = get_s_profile_icon_id()
	
	return data
