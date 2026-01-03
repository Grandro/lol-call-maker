extends Popup
class_name CallEditorSettingsMenuLocalizationSelectLocale

signal locale_selected(p_locale: String)

const _a_LEAGUE_LOCALE_LOC_ID: String = "LOCALE_%s"

var _a_Locale_Idx_Scene: PackedScene = preload("res://Scenes/Call_Editor/Settings/Menus/Localization/Locale_Idx.tscn")

@onready var _a_Locales: VBoxContainer = get_node("Panel/Scroll/VBox/Locales")

var _a_locale_nodes: Dictionary[String, CallEditorSettingsMenuLocalizationLocaleIdx] = {}

func instantiate_locales(p_locales: Array[String] = []) -> void:
	var league_locales: Array[String] = Global.get_league_locales()
	for locale: String in league_locales:
		var text: String = tr(_a_LEAGUE_LOCALE_LOC_ID % locale.to_upper())
		var instance: CallEditorSettingsMenuLocalizationLocaleIdx = _a_Locale_Idx_Scene.instantiate()
		instance.pressed.connect(_on_Locale_Idx_pressed.bind(instance))
		instance.set_locale(locale)
		instance.set_text(text)
		
		_a_locale_nodes[locale] = instance
		if p_locales.has(locale):
			instance.hide()
		
		_a_Locales.add_child(instance)

func delete_locales() -> void:
	for child: CallEditorSettingsMenuLocalizationLocaleIdx in _a_Locales.get_children():
		child.queue_free()
	_a_locale_nodes.clear()

func show_locale(p_locale: String) -> void:
	var instance: CallEditorSettingsMenuLocalizationLocaleIdx = _a_locale_nodes[p_locale]
	instance.show()

func _on_Locale_Idx_pressed(p_instance: CallEditorSettingsMenuLocalizationLocaleIdx) -> void:
	var locale: String = p_instance.get_locale()
	p_instance.hide()
	hide()
	locale_selected.emit(locale)
