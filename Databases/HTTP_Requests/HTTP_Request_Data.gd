extends Resource
class_name HTTPRequestData

@export var _e_url: String = ""
@export_enum("Json", "Image") var _e_file_type: String = "Json"
@export var _e_save_to_file: bool = false
@export var _e_use_ddragon_version: bool = false
@export var _e_use_league_port: bool = false
@export var _e_tls_unsafe: bool = false

func get_url() -> String:
	return _e_url

func get_file_type() -> String:
	return _e_file_type

func get_save_to_file() -> bool:
	return _e_save_to_file

func get_use_ddragon_version() -> bool:
	return _e_use_ddragon_version

func get_use_league_port() -> bool:
	return _e_use_league_port

func get_tls_unsafe() -> bool:
	return _e_tls_unsafe
