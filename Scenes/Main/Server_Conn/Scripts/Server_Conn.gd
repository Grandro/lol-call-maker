extends Control
class_name MainServerConn

signal connected()
signal disconnected()

@onready var _a_IP_Address: LineEdit = get_node("Panel/VBox/VBox/IP_Address/Value")
@onready var _a_Port: LineEdit = get_node("Panel/VBox/VBox/Port/Value")
@onready var _a_Error: Label = get_node("Panel/VBox/VBox/Error")
@onready var _a_Join: Button = get_node("Panel/VBox/VBox/Join")

var _a_enet_peer: ENetMultiplayerPeer = ENetMultiplayerPeer.new()

func _ready() -> void:
	_a_Join.pressed.connect(_on_Join_pressed)
	multiplayer.connection_failed.connect(_on_connection_failed)
	multiplayer.connected_to_server.connect(_on_connected_to_server)
	multiplayer.server_disconnected.connect(_on_server_disconnected)

func close_connection() -> void:
	get_tree().get_multiplayer().set_multiplayer_peer(OfflineMultiplayerPeer.new())

func _connection_lost(p_error: String) -> void:
	_a_Error.set_text(tr(p_error))
	close_connection()
	_enable_GUI()

func _disable_GUI() -> void:
	_a_IP_Address.set_editable(false)
	_a_Port.set_editable(false)
	_a_Join.set_disabled(true)

func _enable_GUI() -> void:
	_a_IP_Address.set_editable(true)
	_a_Port.set_editable(true)
	_a_Join.set_disabled(false)

func _is_ip_address_valid(p_ip_address: String) -> bool:
	if !p_ip_address.is_valid_ip_address():
		return false
	if p_ip_address == "0.0.0.0":
		return false
	if p_ip_address == "255.255.255.255":
		return false
	
	return true

func _is_port_valid(p_port: int) -> bool:
	return p_port >= 1 && p_port <= 65535

func _on_Join_pressed() -> void:
	var ip_address: String = _a_IP_Address.get_text()
	var port: int = int(_a_Port.get_text())
	
	_a_Error.set_text("")
	if !_is_ip_address_valid(ip_address):
		_a_Error.text += "%s\n" % tr("IPADDRESS_INVALID")
		return
	if !_is_port_valid(port):
		_a_Error.text += tr("PORT_INVALID")
		return
	
	_disable_GUI()
	
	var created: Error = _a_enet_peer.create_client(ip_address, port)
	if created == OK:
		get_tree().get_multiplayer().set_multiplayer_peer(_a_enet_peer)

func _on_connection_failed() -> void:
	_connection_lost(tr("SERVER_ERROR_CANTCONNECT"))

func _on_connected_to_server() -> void:
	_enable_GUI()
	connected.emit()

func _on_server_disconnected() -> void:
	_connection_lost(tr("SERVER_ERROR_CONNECTIONLOST"))
	disconnected.emit()
