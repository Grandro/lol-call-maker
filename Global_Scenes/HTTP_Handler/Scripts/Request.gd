extends Node
class_name HTTPHandlerRequest

signal completed(p_response, p_cbs: Array[Callable])

var _a_HTTP_Request_Scene: PackedScene = preload("res://Scenes/HTTP_Request/HTTP_Request.tscn")

var _a_file_path: String = ""
var _a_cbs: Array[Callable] = []

func process(p_request: String, p_params: Array[String], p_key: String, p_headers: Array[String]) -> void:
	var request_data: HTTPRequestData = Databases.get_data_entry("HTTP_Requests", p_request)
	var args: Array[String] = []
	if request_data.get_use_ddragon_version():
		args.push_back(Global.get_ddragon_version())
	if request_data.get_use_league_port():
		args.push_back(Global.get_league_port())
	args.append_array(p_params)
	
	var file_type: String = request_data.get_file_type()
	if request_data.get_save_to_file():
		_a_file_path = p_key
	var url: String = request_data.get_url() % args
	var HTTP: HTTPRequest = _instantiate_http_request(file_type)
	if request_data.get_tls_unsafe():
		HTTP.set_tls_options(TLSOptions.client_unsafe())
	HTTP.request(url, p_headers)

func add_cb(p_cb: Callable) -> void:
	_a_cbs.push_back(p_cb)

func _instantiate_http_request(p_file_type: String) -> HTTPRequest:
	var instance: HTTPRequest = _a_HTTP_Request_Scene.instantiate()
	instance.request_completed.connect(_on_HTTP_Request_request_completed.bind(instance, p_file_type))
	if p_file_type == "Image" && !_a_file_path.is_empty():
		instance.set_use_threads(true)
		instance.set_download_file(_a_file_path)
	add_child(instance)
	
	return instance

func _get_url(p_request: String, p_args: Array[String]) -> String:
	var http_requests_data: Dictionary = Databases.get_data("HTTP_Requests")
	var data: HTTPRequestData = http_requests_data[p_request]
	var url: String = data.get_url() % p_args
	
	return url

func _on_HTTP_Request_request_completed(_p_result: HTTPRequest.Result, p_response_code: HTTPClient.ResponseCode, _p_headers: Array[String],
										p_body: PackedByteArray, p_instance: HTTPRequest, p_type: String) -> void:
	var response = null
	if p_response_code == HTTPClient.RESPONSE_OK:
		match p_type:
			"Json":
				var test_json_conv: JSON = JSON.new()
				test_json_conv.parse(p_body.get_string_from_utf8())
				response = test_json_conv.get_data()
				if !_a_file_path.is_empty():
					Data_Parser.write_json_data(_a_file_path, response)
			
			"Image":
				var path: String = p_instance.get_download_file()
				var img: Image = Image.load_from_file(path)
				var img_texture: ImageTexture = ImageTexture.create_from_image(img)
				response = img_texture
	
	_completed(response)

func _completed(p_response) -> void:
	completed.emit(p_response, _a_cbs)
	queue_free()
