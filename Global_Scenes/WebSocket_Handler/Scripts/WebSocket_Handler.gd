extends Node

var _a_Conn_Entry_Scene: PackedScene = preload("res://Global_Scenes/WebSocket_Handler/Conn_Entry.tscn")

@onready var _a_Conns: Node = get_node("Conns")

var _a_conns = {} # Match conn name to Conn_Entry

func connect_to(p_conn: String, p_cb: Callable) -> void:
	if !_a_conns.has(p_conn):
		var url: String = _get_url(p_conn)
		var instance: WebSocketHandlerConnEntry = _a_Conn_Entry_Scene.instantiate()
		instance.tree_exited.connect(_on_Conn_Entry_tree_exited.bind(p_conn))
		instance.message_received.connect(_on_Conn_Entry_message_received)
		instance.set_name(p_conn)
		instance.start_connection.call_deferred(url)
		
		_a_conns[p_conn] = instance
		_a_Conns.add_child(instance)
	_a_conns[p_conn].add_cb(p_cb)

func disconnect_from(p_conn: String, p_cb: Callable) -> void:
	if !_a_conns.has(p_conn):
		return
	_a_conns[p_conn].remove_cb(p_cb)

func _get_url(p_conn: String) -> String:
	var conns_data: Dictionary = Databases.get_data("WebSocket_Conns")
	var data: WebSocketConnData = conns_data[p_conn]
	var url: String = data.get_url()
	
	return url

func _on_Conn_Entry_tree_exited(p_conn: String) -> void:
	_a_conns.erase(p_conn)

func _on_Conn_Entry_message_received(p_response: Variant, p_cbs: Array[Callable]) -> void:
	for cb: Callable in p_cbs:
		if cb.is_valid():
			cb.call(p_response)
