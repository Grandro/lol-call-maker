extends HBoxContainer
class_name LocaleSelect

signal locale_selected(p_locale: String)

@export var _e_follow_default: bool = false # If locale not manually selected, follow default

const _a_LEAGUE_LOCALE_LOC_ID: String = "LOCALE_%s"

@onready var _a_Options: OptionButton = get_node("Options")
@onready var _a_Revert: TextureButton = get_node("Revert")

var _a_locale_idxs: Dictionary[String, int] = {} # Match locale to idx
var _a_default_locale: String = ""

func _ready() -> void:
	_a_Options.item_selected.connect(_on_Options_item_selected)
	_a_Revert.pressed.connect(_on_Revert_pressed)
	
	_a_Revert.hide()

func update_options(p_locales: Array[String]) -> void:
	_a_Options.clear()
	_a_locale_idxs.clear()
	
	for i: int in p_locales.size():
		var locale: String = p_locales[i]
		var locale_text: String = tr(_a_LEAGUE_LOCALE_LOC_ID % locale.to_upper())
		_a_Options.add_item(locale_text)
		_a_Options.set_item_metadata(i, locale)
		_a_locale_idxs[locale] = i
	
	var curr_locale: String = TranslationServer.get_locale()
	select_locale(curr_locale)

func select_locale(p_locale: String) -> void:
	if _a_locale_idxs.has(p_locale):
		var idx: int = _a_locale_idxs[p_locale]
		_a_Options.select(idx)
		_selected_locale_changed()

func _update_revert_visible() -> void:
	if _a_Options.get_item_count() > 0 && !_a_default_locale.is_empty():
		var locale: String = _a_Options.get_selected_metadata()
		_a_Revert.set_visible(locale != _a_default_locale)

func _selected_locale_changed() -> void:
	_update_revert_visible()
	var locale: String = _a_Options.get_selected_metadata()
	locale_selected.emit(locale)

func get_selected_locale() -> Variant:
	return _a_Options.get_selected_metadata()

func set_default_locale(p_default_locale: String) -> void:
	var was_default: bool = get_selected_locale() == p_default_locale
	_a_default_locale = p_default_locale
	if _e_follow_default && was_default:
		select_locale(p_default_locale)
	_update_revert_visible()

func _on_Options_item_selected(_p_idx: int) -> void:
	_selected_locale_changed()

func _on_Revert_pressed() -> void:
	select_locale(_a_default_locale)
