extends Node
class_name CacheHandlerRequest

signal completed(p_response, p_cbs: Array[Callable])

var _a_request: String
var _a_file_name: String
var _a_cbs: Array[Callable] = []

func process(p_request: String, p_url_arg: String, p_file_name: String) -> void:
	_a_request = p_request
	_a_file_name = p_file_name
	
	var resource_path: String = _get_resource_path()
	if FileAccess.file_exists(resource_path):
		var resource = _load_resource(resource_path)
		_completed(resource)
	else:
		_create_resource_directory()
		HTTP_Handler.request(p_request, _CB_HTTP_Handler, resource_path, [p_url_arg])

func add_cb(p_cb: Callable) -> void:
	_a_cbs.push_back(p_cb)

func _get_resource_path() -> String:
	var cache_path: String = Global.get_cache_path()
	var ddragon_version: String = Global.get_ddragon_version()
	var args: Array[String] = [cache_path, ddragon_version, _a_request, _a_file_name]
	var path: String = "%s%s/%s/%s" % args
	
	return path

func _load_resource(p_resource_path: String):
	var extension: String = p_resource_path.get_extension()
	match extension:
		"png":
			var img: Image = Image.load_from_file(p_resource_path)
			return ImageTexture.create_from_image(img)
		
		"svg":
			var file: FileAccess = FileAccess.open(p_resource_path, FileAccess.READ)
			var buffer: PackedByteArray = file.get_buffer(file.get_length())
			var img: Image = Image.new()
			img.load_svg_from_buffer(buffer)
			return ImageTexture.create_from_image(img)
		
		"json":
			return Data_Parser.load_json_data(p_resource_path)
	
	return null

func _create_resource_directory() -> void:
	var cache_path: String = Global.get_cache_path()
	var ddragon_version: String = Global.get_ddragon_version()
	var path: String = "%s%s/%s" % [cache_path, ddragon_version, _a_request]
	DirAccess.make_dir_recursive_absolute(path)

func _completed(p_response) -> void:
	completed.emit(p_response, _a_cbs)
	queue_free()

func _CB_HTTP_Handler(p_response) -> void:
	_completed(p_response)
