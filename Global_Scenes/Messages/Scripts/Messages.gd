extends CanvasLayer

@onready var _a_Info: Panel = get_node("Info")
@onready var _a_Info_Text: RichTextLabel = get_node("Info/Text")
@onready var _a_Info_OK: Button = get_node("Info/OK")
@onready var _a_Confirm: Panel = get_node("Confirm")
@onready var _a_Confirm_Text: RichTextLabel = get_node("Confirm/Text")
@onready var _a_Confirm_OK: Button = get_node("Confirm/HBox/OK")
@onready var _a_Confirm_Cancel: Button = get_node("Confirm/HBox/Cancel")

var _a_cb: Callable

func _ready() -> void:
	_a_Info.hide()
	_a_Confirm.hide()
	
	_a_Info_OK.pressed.connect(_on_Info_OK_pressed)
	_a_Confirm_OK.pressed.connect(_on_Confirm_OK_pressed)
	_a_Confirm_Cancel.pressed.connect(_on_Confirm_Cancel_pressed)

func show_info(p_text: String, p_cb: Callable = Callable()) -> void:
	_a_Info_Text.set_text(p_text)
	_a_Info.show()
	
	_a_cb = p_cb

func show_confirm(p_text: String, p_cb: Callable = Callable()) -> void:
	_a_Confirm_Text.set_text(p_text)
	_a_Confirm.show()
	
	_a_cb = p_cb

func _on_Info_OK_pressed() -> void:
	if _a_cb.is_valid():
		_a_cb.call("Ok")
	
	_a_Info.hide()

func _on_Confirm_OK_pressed() -> void:
	if _a_cb.is_valid():
		_a_cb.call("Ok")
	
	_a_Confirm.hide()

func _on_Confirm_Cancel_pressed() -> void:
	if _a_cb.is_valid():
		_a_cb.call("Cancel")

	_a_Confirm.hide()
