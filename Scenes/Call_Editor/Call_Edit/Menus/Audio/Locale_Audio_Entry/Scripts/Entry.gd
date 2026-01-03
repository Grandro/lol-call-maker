extends MarginContainer
class_name CallEditorCallMenuAudioLocaleAudioEntryEntry

const _a_AUDIO_PATH: String = "user://Call_Sets/%s/Audio"

@onready var _a_Use_Audio: CheckButton = get_node("VBox/Use_Audio/Value")
@onready var _a_Audio_Select: AudioSelect = get_node("VBox/Audio_Select")

func _ready() -> void:
	_a_Use_Audio.toggled.connect(_on_Use_Audio_toggled)
	
	_a_Audio_Select.hide()

func set_data_init(p_call_set: Dictionary) -> void:
	var audio_dir_path: String = _a_AUDIO_PATH % p_call_set["Name"]
	_a_Use_Audio.set_pressed(false)
	_a_Audio_Select.set_dir_path(audio_dir_path)
	_a_Audio_Select.set_audio_stream("")

func set_data(p_data: Dictionary, p_call_set: Dictionary) -> void:
	var audio_dir_path: String = _a_AUDIO_PATH % p_call_set["Name"]
	_a_Use_Audio.set_pressed(p_data["Active"])
	_a_Audio_Select.set_dir_path(audio_dir_path)
	_a_Audio_Select.set_audio_stream(p_data["Path"])

func get_data() -> Dictionary:
	var data: Dictionary = {}
	data["Active"] = _a_Use_Audio.is_pressed()
	data["Path"] = _a_Audio_Select.get_path_()
	
	return data

func _on_Use_Audio_toggled(p_pressed: bool) -> void:
	_a_Audio_Select.visible = p_pressed
