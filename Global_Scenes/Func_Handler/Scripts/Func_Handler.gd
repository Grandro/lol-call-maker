extends Node

var _a_Request_Scene: PackedScene = preload("res://Global_Scenes/Func_Handler/Request.tscn")

@onready var _a_Requests: Node = get_node("Requests")

var _a_requests: Dictionary = {} # Match request to Request instance

func request(p_request: String, p_cb: Callable) -> void:
	if !_a_requests.has(p_request):
		var instance: FuncHandlerRequest = _a_Request_Scene.instantiate()
		instance.completed.connect(_on_Request_completed.bind(p_request))
		instance.set_name(p_request)
		instance.process.call_deferred(p_request)

		_a_requests[p_request] = instance
		_a_Requests.add_child(instance)
	_a_requests[p_request].add_cb(p_cb)

func _on_Request_completed(p_response: Variant, p_cbs: Array[Callable], p_request: String) -> void:
	_a_requests.erase(p_request)
	for cb: Callable in p_cbs:
		if cb.is_valid():
			cb.call(p_response)
