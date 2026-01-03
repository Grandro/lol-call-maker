extends Node

var _a_Request_Scene: PackedScene = preload("res://Global_Scenes/HTTP_Handler/Request.tscn")

@export var _e_max_active_requests: int = 20

@onready var _a_Requests: Node = get_node("Requests")

var _a_requests: Dictionary[String, HTTPHandlerRequest] = {}
var _a_active_requests: int = 0
var _a_request_queue: Array[Array] = []

func request(p_request: String, p_cb: Callable, p_key: String = "", p_params: Array[String] = [],
			 p_use_header: bool = false, ) -> void:
	var key: String = p_request + p_key
	if _a_requests.has(key):
		_a_requests[key].add_cb(p_cb)
		return
	
	if _a_active_requests == _e_max_active_requests:
		var queue_args: Array = [p_request, p_cb, p_key, p_params, p_use_header]
		_a_request_queue.push_back(queue_args)
	else:
		_instantiate_request(p_request, p_key, p_params, p_use_header)
		_a_active_requests += 1
		_a_requests[key].add_cb(p_cb)

func _instantiate_request(p_request: String, p_key: String, p_params: Array[String], p_use_header: bool) -> void:
	var key: String = p_request + p_key
	var headers: Array[String] = []
	if p_use_header:
		var header: String = get_header()
		headers.push_back(header)
		headers.push_back("Content-Type: application/json")
	
	var instance: HTTPHandlerRequest = _a_Request_Scene.instantiate()
	instance.completed.connect(_on_Request_completed.bind(key))
	instance.set_name(key)
	instance.process.call_deferred(p_request, p_params, p_key, headers)
	
	_a_requests[key] = instance
	_a_Requests.add_child(instance)

func get_header() -> String:
	var league_password: String = Global.get_league_password()
	return "Authorization: Basic %s" % Marshalls.utf8_to_base64("riot:" + league_password)

func _on_Request_completed(p_response, p_cbs: Array[Callable], p_key: String) -> void:
	_a_requests.erase(p_key)
	for cb: Callable in p_cbs:
		if cb.is_valid():
			cb.call(p_response)
	
	_a_active_requests -= 1
	if !_a_request_queue.is_empty():
		var queue_args: Array = _a_request_queue.pop_back()
		var request_: String = queue_args[0]
		var cb: Callable = queue_args[1]
		var key: String = queue_args[2]
		var params: Array[String] = queue_args[3]
		var use_header: bool = queue_args[4]
		request(request_, cb, key, params, use_header)
