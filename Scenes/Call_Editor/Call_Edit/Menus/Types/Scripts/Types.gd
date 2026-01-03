extends CallEditorCallEditMenuBase
class_name CallEditorCallMenuTypes

signal entry_deleted(p_type: String)
signal entry_text_changed(p_last_text: String, p_text: String)

@onready var _a_Editor: CallEditorTypesEditor = get_node("VBox/VBox/Editor")

func _ready() -> void:
	_a_Editor.entry_deleted.connect(_on_entry_deleted)
	_a_Editor.entry_text_changed.connect(_on_entry_text_changed)
	_a_Editor.entry_active_pressed.connect(_on_entry_active_pressed)
	
	_a_Editor.hide()

func open(p_entry_data: Dictionary, p_call_set: Dictionary) -> void:
	var call_set_types: Array[String]; call_set_types.assign(p_call_set["Types"])
	var call_types: Array[String]; call_types.assign(p_entry_data["Types"])
	_a_Editor.open(call_set_types, call_types)
	
	super(p_entry_data, p_call_set)

func _on_entry_deleted(p_type: String) -> void:
	entry_deleted.emit(p_type)

func _on_entry_text_changed(p_last_text: String, p_text: String) -> void:
	entry_text_changed.emit(p_last_text, p_text)

func _on_entry_active_pressed(p_type: String, p_pressed: bool) -> void:
	if p_type.is_empty():
		return
	
	if p_pressed:
		_a_entry_data["Types"].push_back(p_type)
	else:
		_a_entry_data["Types"].erase(p_type)
