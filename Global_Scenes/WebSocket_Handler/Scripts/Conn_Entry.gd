extends Node
class_name WebSocketHandlerConnEntry

signal message_received(p_response: Variant, p_cbs: Array[Callable])

var _a_url: String
var _a_cbs: Array[Callable] = []
var _a_websocket: WebSocketPeer = WebSocketPeer.new()
var _a_last_state: WebSocketPeer.State = WebSocketPeer.STATE_CLOSED

func _ready() -> void:
	set_process(false)

func _process(_p_delta: float) -> void:
	_a_websocket.poll()

	var state: WebSocketPeer.State = _a_websocket.get_ready_state()
	match state:
		WebSocketPeer.STATE_OPEN: _handle_state_open()
		WebSocketPeer.STATE_CLOSED: _handle_state_closed()
	_a_last_state = state

func start_connection(p_url: String) -> void:
	var header: String = HTTP_Handler.get_header()
	var league_port: String = Global.get_league_port()
	_a_websocket.set_handshake_headers(PackedStringArray([header]))
	_a_websocket.connect_to_url("wss://127.0.0.1:%s/" % league_port, TLSOptions.client_unsafe())
	
	_a_url = p_url
	set_process(true)

func add_cb(p_cb: Callable) -> void:
	_a_cbs.push_back(p_cb)

func remove_cb(p_cb: Callable) -> void:
	_a_cbs.erase(p_cb)
	if _a_cbs.is_empty():
		_a_websocket.close()

func _handle_state_open() -> void:
	if _a_last_state == WebSocketPeer.STATE_CONNECTING:
		_a_websocket.send_text(JSON.stringify([5, _a_url]))
	
	while _a_websocket.get_available_packet_count() > 0:
		var response: String = _a_websocket.get_packet().get_string_from_utf8()
		if !response.is_empty():
			message_received.emit(JSON.parse_string(response), _a_cbs)

func _handle_state_closed() -> void:
	set_process(false)
	queue_free()
