extends VBoxContainer
class_name MainLobbySummonerEntry

signal request_host_change()

@onready var _a_Crown: TextureRect = get_node("Crown")
@onready var _a_Name: Label = get_node("Panel/Margin/VBox/Name/Value")
@onready var _a_Icon: TextureRect = get_node("Panel/Margin/VBox/Icon")
@onready var _a_Level: Label = get_node("Panel/Margin/VBox/Level")
@onready var _a_Give_Host: Button = get_node("Panel/Margin/VBox/Give_Host")

var _a_id: int

func _ready() -> void:
	_a_Give_Host.pressed.connect(_on_Give_Host_pressed)
	
	_a_Crown.hide()
	_a_Give_Host.hide()

func set_id(p_id: int) -> void:
	_a_id = p_id

func get_id() -> int:
	return _a_id

func set_crown_visible(p_visible) -> void:
	_a_Crown.set_visible(p_visible)

func set_give_host_visible(p_visible: bool) -> void:
	_a_Give_Host.set_visible(p_visible)

func set_name_(p_name: String) -> void:
	_a_Name.set_text(p_name)

func set_s_profile_icon_id(p_s_profile_icon_id: int) -> void:
	var file_name: String = "%s.png" % p_s_profile_icon_id
	Cache_Handler.request("Profile_Icon", str(p_s_profile_icon_id), file_name, _CB_Cache_Handler_Profile_Icon)

func set_s_level(p_s_level: int) -> void:
	_a_Level.set_text(str(p_s_level))

func _on_Give_Host_pressed() -> void:
	request_host_change.emit()

func _CB_Cache_Handler_Profile_Icon(p_texture: Texture) -> void:
	_a_Icon.set_texture(p_texture)
