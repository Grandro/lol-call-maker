extends PanelContainer
class_name IDSelectTransIdx

@onready var _a_Locale: RichTextLabel = get_node("VBox/Locale")
@onready var _a_Trans: Label = get_node("VBox/Trans/Text")

func set_locale_text(p_text: String) -> void:
	_a_Locale.set_text("[u]%s" % p_text)

func set_translation_text(p_text: String) -> void:
	_a_Trans.set_text(p_text)
