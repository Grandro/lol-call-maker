extends Control
class_name Main

enum Host_States {IS, ISNT, UNASSIGNED}

@onready var _a_Server_Conn: MainServerConn = get_node("Server_Conn")
@onready var _a_Register_Summoner: MainRegisterSummoner = get_node("Register_Summoner")
@onready var _a_Peers: MainPeers = get_node("Peers")
@onready var _a_Lobby: MainLobby = get_node("Lobby")
@onready var _a_Game: MainGame = get_node("Game")
@onready var _a_Settings: MainSettings = get_node("Settings")
@onready var _a_Return: Button = get_node("Return")

var _a_regis_complete: bool = false # League-Cient registration complete?
var _a_websocket_connected: bool = false # Established websocket connections
var _a_host_state: Host_States = Host_States.UNASSIGNED # Is this peer host?

func _ready() -> void:
	_a_Server_Conn.connected.connect(_on_Server_Conn_connected)
	_a_Server_Conn.disconnected.connect(_on_Server_Conn_disconnected)
	_a_Register_Summoner.succeeded.connect(_on_Register_Summoner_succeeded)
	_a_Register_Summoner.failed.connect(_on_Register_Summoner_failed)
	_a_Peers.self_peer_created.connect(_on_Peers_self_peer_created)
	_a_Peers.peer_property_changed.connect(_on_Peers_peer_property_changed)
	_a_Lobby.request_host_change.connect(_on_Lobby_request_host_change)
	_a_Game.summoner_data_updated.connect(_on_Game_summoner_data_updated)
	_a_Settings.data_updated.connect(_on_Settings_data_updated)
	_a_Return.pressed.connect(_on_Return_pressed)
	
	_a_Server_Conn.hide()
	_a_Register_Summoner.show()
	_a_Lobby.hide()
	_a_Game.hide()
	_a_Settings.hide()

@rpc("any_peer")
func league_lobby_joined(_p_party_ID: String) -> void:
	pass

@rpc("any_peer")
func league_lobby_updated(_p_old_party_ID: String, _p_new_party_ID: String) -> void:
	pass

@rpc("any_peer")
func league_lobby_left(_p_party_ID: String) -> void:
	pass

@rpc("any_peer")
func request_lobby_host_change(_p_id: int, _p_party_ID: String) -> void:
	pass

@rpc("any_peer")
func game_summoner_data_updated(_p_game_ID: int, _p_host_state: Host_States, p_peer_id: int, p_data: Dictionary) -> void:
	_a_Game.update_summoner_data(p_peer_id, p_data)

@rpc("any_peer")
func game_settings_updated(_p_game_ID: int, _p_type: String, p_args: Variant) -> void:
	if p_args.is_empty():
		if _a_Game.get_in_progress():
			if !_a_Settings.get_ready():
				var map_id: int = _a_Game.get_map_id()
				var game_mode: String = _a_Game.get_game_mode()
				_a_Settings.set_map_ID(map_id)
				_a_Settings.set_game_mode(game_mode)
			
			var game_ID: int = _a_Game.get_id()
			var settings_data: Dictionary = _a_Settings.get_data()
			game_settings_updated.rpc_id(1, game_ID, "All", settings_data)
	else:
		_a_Settings.set_data(p_args)

@rpc("any_peer")
func game_data_updated(p_locales: Array[String]) -> void:
	_a_Game.set_locales(p_locales)

@rpc("any_peer")
func league_game_left(_p_game_ID: int, _p_delete: bool) -> void:
	pass

@rpc("any_peer")
func host_updated(p_id: int) -> void:
	var is_host: bool = multiplayer.get_unique_id() == p_id
	if is_host:
		_a_host_state = Host_States.IS
	else:
		_a_host_state = Host_States.ISNT
	_a_Lobby.update_host.call_deferred(p_id, is_host)
	_a_Settings.set_visible(is_host)

@rpc("any_peer")
func lobby_joined(p_party_ID: String, p_ids: Array[int]) -> void:
	var data: Array[Dictionary] = []
	for id: int in p_ids:
		var instance: MainPeersPeerEntry = _a_Peers.get_peer(id)
		var peer_data: Dictionary = instance.get_data()
		data.push_back(peer_data)
	
	_a_Lobby.instantiate_summoners(p_ids, data)
	_a_Lobby.set_party_ID(p_party_ID)

@rpc("any_peer")
func lobby_updated(p_party_ID: String) -> void:
	_a_Lobby.set_party_ID(p_party_ID)

@rpc("any_peer")
func lobby_left() -> void:
	_a_Lobby.clear_summoners()
	_a_Lobby.set_party_ID("")
	
	if !_a_Game.get_in_progress():
		_a_host_state = Host_States.UNASSIGNED
		_a_Settings.hide()

@rpc("any_peer")
func peer_joined_lobby(p_id: int) -> void:
	var instance: MainPeersPeerEntry = _a_Peers.get_peer(p_id)
	var data: Dictionary = instance.get_data()
	_a_Lobby.instantiate_summoner(p_id, data)

@rpc("any_peer")
func peer_left_lobby(p_id: int) -> void:
	_a_Lobby.delete_summoner(p_id)

@rpc("any_peer")
func game_joined(p_peer_ids: Array[int]) -> void:
	var peers: Dictionary[int, MainPeersPeerEntry] = _a_Peers.get_peers()
	for id: int in p_peer_ids:
		_a_Game.instantiate_summoner(id, peers[id])

@rpc("any_peer")
func game_left() -> void:
	_a_Game.close()
	_a_Settings.hide()

@rpc("any_peer")
func peer_joined_game(p_id: int) -> void:
	var instance: MainPeersPeerEntry = _a_Peers.get_peer(p_id)
	_a_Game.instantiate_summoner(p_id, instance)

@rpc("any_peer")
func peer_left_game(p_id: int) -> void:
	_a_Game.delete_summoner(p_id)

@rpc("any_peer")
func game_call_generated(p_data: Dictionary, p_locale: String) -> void:
	_a_Game.display_call(p_data, p_locale)

func _update_peer_data(p_lobby_data: Dictionary) -> void:
	var s_game_name: String = p_lobby_data["gameName"]
	var s_tag_line: String = p_lobby_data["tagLine"]
	var s_level: int = p_lobby_data["summonerLevel"]
	var s_icon_id: int = p_lobby_data["profileIconId"]
	var id: int = multiplayer.get_unique_id()
	var instance: MainPeersPeerEntry = _a_Peers.get_peer(id)
	
	if s_game_name != instance.get_s_game_name():
		instance.property_change.rpc_id(1, "s_game_name", s_game_name)
	if s_tag_line != instance.get_s_tag_line():
		instance.property_change.rpc_id(1, "s_tag_line", s_tag_line)
	if s_level != instance.get_s_level():
		instance.property_change.rpc_id(1, "s_level", s_level)
	if s_icon_id != instance.get_s_profile_icon_id():
		instance.property_change.rpc_id(1, "s_profile_icon_id", s_icon_id)

func _gameflow_session_updated(p_data: Dictionary) -> void:
	match p_data["phase"]:
		"InProgress":
			if _a_Game.get_in_progress():
				return
			var game_id: int = int(p_data["gameData"]["gameId"])
			if game_id == 0:
				return
			_a_Game.open(game_id)
		
		"WaitingForStats":
			if !_a_Game.get_in_progress():
				return
			
			var game_id: int = _a_Game.get_id()
			league_game_left.rpc_id(1, game_id, true)
			_a_Game.close()
		
		_:
			if !_a_Game.get_in_progress():
				return
			
			var game_id: int = _a_Game.get_id()
			league_game_left.rpc_id(1, game_id, false)
			_a_Game.close()

func _on_Server_Conn_connected() -> void:
	_a_Server_Conn.hide()
	_a_Lobby.show()

func _on_Server_Conn_disconnected() -> void:
	# Revert data
	WebSocket_Handler.disconnect_from("Curr_Summoner", _CB_WebSocket_Handler_Curr_Summoner)
	WebSocket_Handler.disconnect_from("Gameflow_Session", _CB_WebSocket_Handler_Gameflow_Session)
	WebSocket_Handler.disconnect_from("Lobby", _CB_WebSocket_Handler_Lobby)
	
	_a_Peers.clear_peers()
	_a_Lobby.clear_summoners()
	_a_Lobby.hide()
	_a_Game.close()
	# -----------
	
	_a_regis_complete = false
	_a_websocket_connected = false
	_a_host_state = Host_States.UNASSIGNED
	_a_Server_Conn.show()

func _on_Register_Summoner_succeeded() -> void:
	if _a_regis_complete:
		return
	_a_regis_complete = true
	
	_a_Register_Summoner.hide()
	_a_Server_Conn.show()

func _on_Register_Summoner_failed() -> void:
	if _a_regis_complete:
		# Revert data
		WebSocket_Handler.disconnect_from("Curr_Summoner", _CB_WebSocket_Handler_Curr_Summoner)
		WebSocket_Handler.disconnect_from("Gameflow_Session", _CB_WebSocket_Handler_Gameflow_Session)
		WebSocket_Handler.disconnect_from("Lobby", _CB_WebSocket_Handler_Lobby)
		
		_a_Peers.clear_peers()
		_a_Lobby.clear_summoners()
		_a_Lobby.hide()
		_a_Game.close()
		_a_Settings.hide()
		_a_Server_Conn.close_connection()
		_a_Server_Conn.hide()
	
	_a_regis_complete = false
	_a_websocket_connected = false
	_a_host_state = Host_States.UNASSIGNED
	_a_Register_Summoner.show()

func _on_Peers_self_peer_created() -> void:
	WebSocket_Handler.connect_to("Curr_Summoner", _CB_WebSocket_Handler_Curr_Summoner)
	WebSocket_Handler.connect_to("Gameflow_Session", _CB_WebSocket_Handler_Gameflow_Session)
	WebSocket_Handler.connect_to("Lobby", _CB_WebSocket_Handler_Lobby)
	
	var curr_summoner_params: Array[String] = []
	var gameflow_session_params: Array[String] = []
	var lobby_params: Array[String] = []
	HTTP_Handler.request("Curr_Summoner", _CB_HTTP_Handler_Curr_Summoner, "", curr_summoner_params, true)
	HTTP_Handler.request("Gameflow_Session", _CB_HTTP_Handler_Gameflow_Session, "", gameflow_session_params, true)
	HTTP_Handler.request("Lobby", _CB_HTTP_Handler_Lobby, "", lobby_params, true)
	_a_websocket_connected = true

func _on_Peers_peer_property_changed(p_id: int, p_property: String, p_value: Variant) -> void:
	# Property of a peer changed, update data where needed
	_a_Lobby.update_summoner_property(p_id, p_property, p_value)

func _on_Lobby_request_host_change(p_id: int, p_party_ID: String) -> void:
	request_lobby_host_change.rpc_id(1, p_id, p_party_ID)

func _on_Game_summoner_data_updated(p_game_ID: int, p_peer_id: int, p_data: Dictionary) -> void:
	game_summoner_data_updated.rpc_id(1, p_game_ID, _a_host_state, p_peer_id, p_data)

func _on_Settings_data_updated(p_type: String, p_args: Variant) -> void:
	if _a_Game.get_in_progress():
		var game_ID: int = _a_Game.get_id()
		game_settings_updated.rpc_id(1, game_ID, p_type, p_args)

func _on_Return_pressed() -> void:
	_a_Server_Conn.close_connection()
	if _a_websocket_connected:
		WebSocket_Handler.disconnect_from("Curr_Summoner", _CB_WebSocket_Handler_Curr_Summoner)
		WebSocket_Handler.disconnect_from("Gameflow_Session", _CB_WebSocket_Handler_Gameflow_Session)
		WebSocket_Handler.disconnect_from("Lobby", _CB_WebSocket_Handler_Lobby)
	
	var title_screen_scene: PackedScene = Global.get_title_screen_scene()
	get_tree().change_scene_to_packed(title_screen_scene)

func _CB_WebSocket_Handler_Curr_Summoner(p_response: Array) -> void:
	var opcode: int = p_response[0]
	if opcode != 8:
		return
	
	var args: Dictionary = p_response[2]
	var uri: String = args["uri"]
	if uri == "/lol-summoner/v1/current-summoner":
		var data: Dictionary = args["data"]
		_update_peer_data(data)

func _CB_HTTP_Handler_Curr_Summoner(p_response: Dictionary) -> void:
	_update_peer_data(p_response)

# None / Lobby / ChampSelect / InProgress / WaitingForStats / TerminatedInError
func _CB_WebSocket_Handler_Gameflow_Session(p_response: Array) -> void:
	var opcode: int = p_response[0]
	if opcode != 8:
		return
	
	var args: Dictionary = p_response[2]
	var data: Dictionary = args["data"]
	_gameflow_session_updated(data)

func _CB_HTTP_Handler_Gameflow_Session(p_response) -> void:
	if p_response == null:
		return
	
	_gameflow_session_updated(p_response)

func _CB_WebSocket_Handler_Lobby(p_response: Array) -> void:
	var opcode: int = p_response[0]
	if opcode != 8:
		return
	
	var args: Dictionary = p_response[2]
	var uri: String = args["uri"]
	if uri == "/lol-lobby/v2/lobby":
		var event_type: String = args["eventType"]
		match event_type:
			"Create":
				var data: Dictionary = args["data"]
				var party_ID: String = data["partyId"]
				_a_Settings.set_map_ID(data["gameConfig"]["mapId"])
				_a_Settings.set_game_mode(data["gameConfig"]["gameMode"])
				league_lobby_joined.rpc_id(1, party_ID)
			
			"Update":
				if _a_host_state == Host_States.IS:
					var data: Dictionary = args["data"]
					var old_party_ID: String = _a_Lobby.get_party_ID()
					var new_party_ID: String = data["partyId"]
					_a_Settings.set_map_ID(data["gameConfig"]["mapId"])
					_a_Settings.set_game_mode(data["gameConfig"]["gameMode"])
					league_lobby_updated.rpc_id(1, old_party_ID, new_party_ID)
			
			"Delete":
				var party_ID: String = _a_Lobby.get_party_ID()
				league_lobby_left.rpc_id(1, party_ID)

func _CB_HTTP_Handler_Lobby(p_response: Variant) -> void:
	if p_response == null:
		return
	if p_response.has("errorCode"):
		return
	
	var party_ID: String = p_response["partyId"]
	_a_Settings.set_map_ID(p_response["gameConfig"]["mapId"])
	_a_Settings.set_game_mode(p_response["gameConfig"]["gameMode"])
	league_lobby_joined.rpc_id(1, party_ID)
