extends Node
class_name MainPeers

signal self_peer_created()
signal peer_property_changed(p_id: int, p_property: String, p_value: Variant)

var _a_Peer_Scene: PackedScene = preload("res://Scenes/Main/Peers/Peer_Entry.tscn")

var _a_peers: Dictionary[int, MainPeersPeerEntry] = {} # Match id to peer instance

@rpc("any_peer")
func create_peer(p_id: int, p_data: Dictionary = {}) -> void:
	var instance: MainPeersPeerEntry = _a_Peer_Scene.instantiate()
	instance.self_peer_created.connect(_on_Peer_self_peer_created)
	instance.property_changed.connect(_on_Peer_property_changed.bind(p_id))
	instance.set_name(str(p_id))
	instance.set_id(p_id)
	
	if !p_data.is_empty():
		var s_game_name: String = p_data["S_Game_Name"]
		var s_tag_line: String = p_data["S_Tag_Line"]
		var s_level: int = p_data["S_Level"]
		var s_profile_icon_id: int = p_data["S_Profile_Icon_ID"]
		instance.set_s_game_name.call_deferred(s_game_name)
		instance.set_s_tag_line.call_deferred(s_tag_line)
		instance.set_s_level.call_deferred(s_level)
		instance.set_s_profile_icon_id.call_deferred(s_profile_icon_id)
	
	_a_peers[p_id] = instance
	add_child(instance)

@rpc("any_peer")
func delete_peer(p_id: int) -> void:
	var instance: MainPeersPeerEntry = get_peer(p_id)
	_a_peers.erase(p_id)
	instance.queue_free()

func get_peer(p_id: int) -> MainPeersPeerEntry:
	return _a_peers[p_id]

func get_peers() -> Dictionary[int, MainPeersPeerEntry]:
	return _a_peers

func clear_peers() -> void:
	_a_peers.clear()
	for child: MainPeersPeerEntry in get_children():
		child.queue_free()

func _on_Peer_self_peer_created() -> void:
	self_peer_created.emit()

func _on_Peer_property_changed(p_property: String, p_value: Variant, p_id: int) -> void:
	peer_property_changed.emit(p_id, p_property, p_value)
