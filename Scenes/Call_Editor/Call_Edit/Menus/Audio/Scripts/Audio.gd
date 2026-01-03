extends CallEditorCallEditMenuBase
class_name CallEditorCallMenuAudio

@onready var _a_Start: CallEditorCallMenuAudioLocaleAudioEntry = get_node("VBox/Scroll/VBox/Start")
@onready var _a_End: CallEditorCallMenuAudioLocaleAudioEntry = get_node("VBox/Scroll/VBox/End")

func open(p_entry_data: Dictionary, p_call_set: Dictionary) -> void:
	var data: Dictionary = p_entry_data["Audio"]
	var locales: Array[String] = _get_call_set_locales(p_call_set)
	if data["Start"].is_empty():
		_a_Start.set_data_init(p_call_set, locales)
	else:
		_a_Start.set_data(data["Start"], p_call_set, locales)
	if data["End"].is_empty():
		_a_End.set_data_init(p_call_set, locales)
	else:
		_a_End.set_data(data["End"], p_call_set, locales)
	_a_End.set_visible(p_entry_data["Time"]["Completion"])
	
	super(p_entry_data, p_call_set)

func close() -> void:
	var data: Dictionary = _a_entry_data["Audio"]
	data["Start"] = _a_Start.get_data()
	data["End"] = _a_End.get_data()
	
	super()
