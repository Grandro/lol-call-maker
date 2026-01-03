extends Node

signal prep_finished()

var _a_Title_Screen_Scene: PackedScene = preload("res://Scenes/Title_Screen/Title_Screen.tscn")
var _a_Grayscale_Shader: ShaderMaterial = preload("res://Global_Resources/Shaders/Grayscale.tres")

const _a_CACHE_PATH = "user://Cache/"
const _a_SET_PATH: String = "user://Call_Sets/%s/"
const _a_SETS_PATH: String = "user://Call_Sets/"
const _a_LANES: Array[String] = ["Top", "Jungle", "Middle", "Bottom", "Utility", "Fill", "Lane"]

var _a_ddragon_version: String = ""
var _a_league_locales: Array[String] = []
var _a_league_password: String = ""
var _a_league_port: String = ""
var _a_prep_count = 0

func _ready() -> void:
	HTTP_Handler.request("DDragon_Version", _CB_HTTP_Handler_DDragon_Version)
	HTTP_Handler.request("League_Locales", _CB_HTTP_Handler_League_Locales)

func seconds_to_time_hours(p_seconds: int) -> Array[int]:
	var hours: int = int(p_seconds / 3600.0)
	p_seconds -= hours * 3600
	var minutes: int = int(p_seconds / 60.0)
	p_seconds -= minutes * 60
	
	return [hours, minutes, p_seconds]

func seconds_to_time_minutes(p_seconds: int) -> Array[int]:
	var minutes: int = int(p_seconds / 60.0)
	p_seconds -= minutes * 60
	
	return [minutes, p_seconds]

func time_to_seconds(p_hours: int, p_minutes: int, p_seconds: int) -> int:
	var seconds: int = p_hours * 3600
	seconds += p_minutes * 60
	seconds += p_seconds
	
	return seconds

func _inc_prep_count() -> void:
	_a_prep_count += 1
	if _a_prep_count == 2:
		prep_finished.emit()

func get_league_locale_from_os_locale():
	var os_locale: String = OS.get_locale()
	for league_locale: String in _a_league_locales:
		if os_locale.begins_with(league_locale):
			return league_locale
	
	return "en_US"

func get_title_screen_scene() -> PackedScene:
	return _a_Title_Screen_Scene

func get_grayscale_shader() -> ShaderMaterial:
	return _a_Grayscale_Shader

func get_cache_path() -> String:
	return _a_CACHE_PATH

func get_set_path() -> String:
	return _a_SET_PATH

func get_sets_path() -> String:
	return _a_SETS_PATH

func get_lanes() -> Array[String]:
	return _a_LANES

func get_ddragon_version() -> String:
	return _a_ddragon_version

func get_league_locales() -> Array[String]:
	return _a_league_locales

func set_league_password(p_league_password: String) -> void:
	_a_league_password = p_league_password

func get_league_password() -> String:
	return _a_league_password

func set_league_port(p_league_port: String) -> void:
	_a_league_port = p_league_port

func get_league_port() -> String:
	return _a_league_port

func get_prep_finished() -> bool:
	return _a_prep_count == 2

func _CB_HTTP_Handler_DDragon_Version(p_versions: Variant) -> void:
	if p_versions == null:
		HTTP_Handler.request("DDragon_Version", _CB_HTTP_Handler_DDragon_Version)
		return
	
	_a_ddragon_version = p_versions[0]
	_inc_prep_count()

func _CB_HTTP_Handler_League_Locales(p_league_locales: Variant) -> void:
	if p_league_locales == null:
		HTTP_Handler.request("League_Locales", _CB_HTTP_Handler_League_Locales)
		return
	
	_a_league_locales.assign(p_league_locales)
	_inc_prep_count()
