extends VBoxContainer
class_name IDSelect

var _a_ID_Idx_Scene: PackedScene = preload("res://Scenes/ID_Select/ID_Idx.tscn")
var _a_Trans_Idx_Scene: PackedScene = preload("res://Scenes/ID_Select/Trans_Idx.tscn")

const _a_LEAGUE_LOCALE_LOC_ID: String = "LOCALE_%s"
const _a_SPEAKER_PATH: String = "res://Scenes/ID_Select/Sprites/Speaker_%s.png"

@export var _e_utterance_id: int = 1

@onready var _a_ID_Button: Button = get_node("Options/ID")
@onready var _a_Locale: LocaleSelect = get_node("Options/Locale")
@onready var _a_Speaker: TextureButton = get_node("Options/Speaker")
@onready var _a_Trans: PanelContainer = get_node("Trans")
@onready var _a_Trans_Locale: RichTextLabel = get_node("Trans/VBox/Locale")
@onready var _a_Trans_Text: Label = get_node("Trans/VBox/Scroll/Text")
@onready var _a_Select: Control = get_node("Canvas/Select")
@onready var _a_Return: Button = get_node("Canvas/Select/VBox/Return")
@onready var _a_ID_VBox: VBoxContainer = get_node("Canvas/Select/VBox/HBox/IDs/VBox/Scroll/VBox")
@onready var _a_Trans_VBox: VBoxContainer = get_node("Canvas/Select/VBox/HBox/Trans/VBox/Scroll/VBox")
@onready var _a_OK: Button = get_node("Canvas/Select/VBox/OK")

var _a_table: Array[Dictionary] = []
var _a_ID: String = ""

func _ready() -> void:
	_a_ID_Button.pressed.connect(_on_ID_Button_pressed)
	_a_Locale.locale_selected.connect(_on_Locale_locale_selected)
	_a_Speaker.toggled.connect(_on_Speaker_toggled)
	_a_Return.pressed.connect(_on_Return_pressed)
	_a_OK.pressed.connect(_on_OK_pressed)
	
	var locale: String = TranslationServer.get_locale()
	_a_Locale.set_default_locale(locale)
	
	_a_Locale.hide()
	_a_Speaker.hide()
	_a_Trans.hide()
	_a_Select.hide()

func open() -> void:
	_instantiate_IDs()
	_a_Select.show()

func close() -> void:
	_delete_IDs()
	_delete_translations()
	
	_a_Select.hide()
	_a_OK.hide()

func _instantiate_IDs() -> void:
	for i: int in _a_table.size():
		var instance: Button = _a_ID_Idx_Scene.instantiate()
		var ID: String = _a_table[i].keys()[0]
		instance.pressed.connect(_on_ID_Idx_pressed.bind(ID))
		instance.set_name(ID)
		instance.set_text(ID)
		
		_a_ID_VBox.add_child(instance)

func _instantiate_translations() -> void:
	var idx: int
	for i: int in _a_table.size():
		var ID: String = _a_table[i].keys()[0]
		if _a_ID == ID:
			idx = i
			break
	
	var locales: Dictionary = _a_table[idx][_a_ID]
	for locale: String in locales:
		var trans: String = _a_table[idx][_a_ID][locale]
		var instance: IDSelectTransIdx = _a_Trans_Idx_Scene.instantiate()
		var trans_text: String = tr(_a_LEAGUE_LOCALE_LOC_ID % locale.to_upper())
		instance.set_name(locale)
		instance.set_locale_text.call_deferred(trans_text)
		instance.set_translation_text.call_deferred(trans)
		
		_a_Trans_VBox.add_child(instance)

func _delete_IDs() -> void:
	for child: Button in _a_ID_VBox.get_children():
		child.queue_free()

func _delete_translations() -> void:
	for child: IDSelectTransIdx in _a_Trans_VBox.get_children():
		child.queue_free()

func _update_translation() -> void:
	if _a_ID.is_empty():
		_a_Speaker.hide()
		_a_Trans.hide()
		_a_Trans_Locale.set_text("")
		_a_Trans_Text.set_text("")
		_a_ID_Button.set_text(tr("SELECT_ID"))
		return
	
	var idx: int
	for i: int in _a_table.size():
		var ID: String = _a_table[i].keys()[0]
		if _a_ID == ID:
			idx = i
			break
	
	var locale: String = _a_Locale.get_selected_locale()
	if !_a_table[idx][_a_ID].has(locale):
		locale = _a_table[idx][_a_ID].keys()[0]
	
	var trans: String = _a_table[idx][_a_ID][locale]
	_a_Trans_Locale.set_text("[u]%s" % locale)
	_a_Trans_Text.set_text(trans)
	_a_Trans.show()
	_a_Speaker.show()
	_a_Locale.show()
	_a_ID_Button.set_text(_a_ID)

func _set_speaker_texture(p_state: String) -> void:
	_a_Speaker.set_texture_normal(load(_a_SPEAKER_PATH % p_state))

func _set_data(p_call_set) -> void:
	if p_call_set["Localization"].has("Table"):
		_a_table.assign(p_call_set["Localization"]["Table"])
	else:
		_a_table.clear()
	
	var locales: Array[String] = []
	if !_a_table.is_empty():
		var ID: String = _a_table[0].keys()[0]
		locales.assign(_a_table[0][ID].keys())
	_a_Locale.update_options(locales)

func set_data_init(p_call_set: Dictionary) -> void:
	_set_data(p_call_set)
	_a_ID = ""

func set_data(p_data: Dictionary, p_call_set: Dictionary) -> void:
	_set_data(p_call_set)
	_a_ID = p_data["ID"]
	_a_Locale.select_locale(p_data["Locale"])

func get_data() -> Dictionary:
	var data: Dictionary = {}
	data["ID"] = _a_ID
	data["Locale"] = _a_Locale.get_selected_locale()
	
	return data

func _on_Speaker_toggled(p_pressed: bool) -> void:
	if p_pressed:
		var trans: String = _a_Trans_Text.get_text()
		if !trans.is_empty():
			var locale: String = _a_Locale.get_selected_locale()
			var voices: PackedStringArray = DisplayServer.tts_get_voices_for_language(locale)
			if voices.is_empty():
				return
			
			DisplayServer.tts_speak(trans, voices[0], 50, 1.0, 1.0, _e_utterance_id, true)
			DisplayServer.tts_set_utterance_callback(DisplayServer.TTS_UTTERANCE_ENDED, _CB_TTS_Utterance_Ended)
			DisplayServer.tts_set_utterance_callback(DisplayServer.TTS_UTTERANCE_CANCELED, _CB_TTS_Utterance_Ended)
			_set_speaker_texture("Active")
	else:
		DisplayServer.tts_stop()
		_set_speaker_texture("Normal")

func _on_ID_Button_pressed() -> void:
	open()

func _on_Locale_locale_selected(_p_locale: String) -> void:
	_update_translation()

func _on_Return_pressed() -> void:
	close()

func _on_OK_pressed() -> void:
	_update_translation()
	close()

func _on_ID_Idx_pressed(p_ID: String) -> void:
	_a_ID = p_ID
	_a_OK.show()
	
	_delete_translations()
	_instantiate_translations()

func _CB_TTS_Utterance_Ended(p_utterance_id: int) -> void:
	if p_utterance_id == _e_utterance_id:
		_a_Speaker.set_pressed_no_signal(false)
		_set_speaker_texture("Normal")
