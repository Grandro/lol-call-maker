extends Node
class_name MainGameCallEntry

@onready var _a_Start_Audio: AudioStreamPlayer = get_node("Start_Audio")
@onready var _a_End_Audio: AudioStreamPlayer = get_node("End_Audio")
@onready var _a_Duration: Timer = get_node("Duration")

var _a_tts_voice: String
var _a_start_type: String # TTS/Audio
var _a_start_text: String
var _a_end_type: String # TTS/Audio
var _a_end_text: String
var _a_duration: float = 0.0

func _ready() -> void:
	_a_Duration.timeout.connect(_on_Duration_timeout)
	
	match _a_start_type:
		"TTS":
			DisplayServer.tts_speak(_a_start_text, _a_tts_voice, 50, 1.0, 1.0, 1, true)
			DisplayServer.tts_set_utterance_callback(DisplayServer.TTS_UTTERANCE_ENDED, _CB_TTS_Utterance_Ended)
		"Audio":
			_a_Start_Audio.finished.connect(_on_Start_Audio_finished)
			_a_Start_Audio.play()
	
	if _a_duration > 0.0:
		_a_Duration.start(_a_duration)

func set_tts_voice(p_tts_voice: String) -> void:
	_a_tts_voice = p_tts_voice

func set_start_type(p_start_type: String) -> void:
	_a_start_type = p_start_type

func set_start_text(p_start_text: String) -> void:
	_a_start_text = p_start_text

func set_start_audio_stream(p_start_audio_stream: AudioStream) -> void:
	_a_Start_Audio.set_stream(p_start_audio_stream)

func set_end_type(p_end_type: String) -> void:
	_a_end_type = p_end_type

func set_end_text(p_end_text: String) -> void:
	_a_end_text = p_end_text

func set_end_audio_stream(p_end_audio_stream: AudioStream) -> void:
	_a_End_Audio.set_stream(p_end_audio_stream)

func set_duration(p_duration: float) -> void:
	_a_duration = p_duration

func _on_Duration_timeout() -> void:
	match _a_end_type:
		"TTS":
			DisplayServer.tts_speak(_a_end_text, _a_tts_voice, 50, 1.0, 1.0, 2, true)
			DisplayServer.tts_set_utterance_callback(DisplayServer.TTS_UTTERANCE_ENDED, _CB_TTS_Utterance_Ended)
		"Audio":
			_a_End_Audio.finished.connect(_on_End_Audio_finished)
			_a_End_Audio.play()

func _on_Start_Audio_finished() -> void:
	if _a_duration == 0.0:
		queue_free()

func _on_End_Audio_finished() -> void:
	queue_free()

func _CB_TTS_Utterance_Ended(p_utterance_id: int) -> void:
	match p_utterance_id:
		1:
			if _a_duration == 0.0:
				queue_free()
		2:
			queue_free()
