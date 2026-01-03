extends Control
class_name MainLobby

signal request_host_change(p_id: int, p_party_ID: String)

var _a_Summoner_Entry_Scene: PackedScene = preload("res://Scenes/Main/Lobby/Summoner_Entry/Summoner_Entry.tscn")

@onready var _a_Summoners: HBoxContainer = get_node("Summoners")

var _a_party_ID: String
var _a_summoner_entries: Dictionary[int, MainLobbySummonerEntry] = {} # Match peer id to entry instance
var _a_host_id: int = -1

func instantiate_summoners(p_ids: Array[int], p_data: Array[Dictionary]) -> void:
	for i: int in p_ids.size():
		var id: int = p_ids[i]
		var args: Dictionary = p_data[i]
		instantiate_summoner(id, args)

func instantiate_summoner(p_id: int, p_data: Dictionary) -> void:
	var instance: MainLobbySummonerEntry = _a_Summoner_Entry_Scene.instantiate()
	var s_game_name: String = p_data["S_Game_Name"]
	var s_tag_line: String = p_data["S_Tag_Line"]
	var s_level: int = p_data["S_Level"]
	var s_profile_icon_id: int = p_data["S_Profile_Icon_ID"]
	instance.request_host_change.connect(_on_Summoner_Entry_request_host_change.bind(p_id))
	instance.set_name(s_game_name + "#" + s_tag_line)
	instance.set_id(p_id)
	instance.set_name_.call_deferred(s_game_name + "#" + s_tag_line)
	instance.set_s_level.call_deferred(s_level)
	instance.set_s_profile_icon_id.call_deferred(s_profile_icon_id)
	if _a_host_id != p_id && _a_host_id != -1:
		instance.set_give_host_visible.call_deferred(true)
	
	_a_summoner_entries[p_id] = instance
	_a_Summoners.add_child(instance)

func delete_summoner(p_id: int) -> void:
	var instance: MainLobbySummonerEntry = _a_summoner_entries[p_id]
	_a_summoner_entries.erase(p_id)
	instance.queue_free()

func update_summoner_property(p_id: int, p_property: String, p_value: Variant) -> void:
	if !_a_summoner_entries.has(p_id):
		return
	
	var instance: MainLobbySummonerEntry = _a_summoner_entries[p_id]
	var func_name: String = "set_%s" % p_property
	if instance.has_method(func_name):
		instance.call(func_name, p_value)

func clear_summoners() -> void:
	_a_summoner_entries.clear()
	for child: MainLobbySummonerEntry in _a_Summoners.get_children():
		child.queue_free()

func update_host(p_id: int, p_self_host: bool) -> void:
	_a_host_id = p_id
	
	for child: MainLobbySummonerEntry in _a_Summoners.get_children():
		var id: int = child.get_id()
		if id == p_id:
			child.set_crown_visible(true)
			child.set_give_host_visible(false)
		else:
			child.set_crown_visible(false)
			child.set_give_host_visible(p_self_host)

func get_summoner_count() -> int:
	return _a_Summoners.get_child_count()

func set_party_ID(p_party_ID: String) -> void:
	_a_party_ID = p_party_ID

func get_party_ID() -> String:
	return _a_party_ID

func _on_Summoner_Entry_request_host_change(p_id: int) -> void:
	request_host_change.emit(p_id, _a_party_ID)
