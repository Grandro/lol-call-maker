extends PanelContainer
class_name CallEditorSettingsMenuCalls

signal entry_pressed(p_entry: CallEditorSettingsMenuCallsEntry)
signal closed()

var _a_Entry_Scene: PackedScene = preload("res://Scenes/Call_Editor/Settings/Menus/Calls/Entry.tscn")

const _a_SORT_OPTIONS: Array[String] = ["NAME", "CREATED", "CHANGED"]
const _a_SORT_LOC_ID: String = "SORT_BY_%s_%s"

@onready var _a_Return: Button = get_node("VBox/Return")
@onready var _a_Sort_By_Options: OptionButton = get_node("VBox/Options/Sort_By/Options")
@onready var _a_Entries: VBoxContainer = get_node("VBox/Scroll/VBox/Entries")
@onready var _a_Add: Button = get_node("VBox/Scroll/VBox/Add")

var _a_localization: Dictionary

func _ready() -> void:
	_a_Return.pressed.connect(_on_Return_pressed)
	_a_Sort_By_Options.item_selected.connect(_on_Sort_By_Options_item_selected)
	_a_Add.pressed.connect(_on_Add_pressed)
	
	_add_sort_options()
	
	hide()

func open(p_localization: Dictionary) -> void:
	_a_localization = p_localization
	for child: CallEditorSettingsMenuCallsEntry in _a_Entries.get_children():
		child.set_localization(p_localization)
		child.update_display_data()
	
	show()

func close() -> void:
	hide()
	closed.emit()

func instantiate_entries(p_calls: Array) -> void:
	_clear_entries()
	for data: Dictionary in p_calls:
		var instance: CallEditorSettingsMenuCallsEntry = _instantiate_entry(data)
		_a_Entries.add_child(instance)

func _clear_entries() -> void:
	for child: CallEditorSettingsMenuCallsEntry in _a_Entries.get_children():
		child.queue_free()

func _instantiate_entry(p_data: Dictionary = {}) -> CallEditorSettingsMenuCallsEntry:
	var instance: CallEditorSettingsMenuCallsEntry = _a_Entry_Scene.instantiate()
	instance.select_pressed.connect(_on_Entry_pressed.bind(instance))
	instance.delete_requested.connect(_on_Entry_delete_requested.bind(instance))
	instance.set_data(p_data)
	
	return instance

func _add_sort_options() -> void:
	for i: int in _a_SORT_OPTIONS.size():
		var option: String = _a_SORT_OPTIONS[i]
		var high_id: String = _a_SORT_LOC_ID % [option, "HIGH"]
		var low_id: String = _a_SORT_LOC_ID % [option, "LOW"]
		_a_Sort_By_Options.add_item(high_id, i * 2)
		_a_Sort_By_Options.set_item_metadata(i * 2, option + "_HIGH")
		_a_Sort_By_Options.add_item(low_id, i * 2 + 1)
		_a_Sort_By_Options.set_item_metadata(i * 2 + 1, option + "_LOW")

func get_data() -> Array[Dictionary]:
	var data: Array[Dictionary] = []
	for child: CallEditorSettingsMenuCallsEntry in _a_Entries.get_children():
		var child_data: Dictionary = child.get_data()
		data.push_back(child_data)
	
	return data

func _on_Return_pressed() -> void:
	close()

func _on_Sort_By_Options_item_selected(p_idx: int) -> void:
	print("SORT: ", _a_Sort_By_Options.get_item_metadata(p_idx))

func _on_Add_pressed() -> void:
	var instance: CallEditorSettingsMenuCallsEntry = _instantiate_entry()
	instance.set_localization(_a_localization)
	instance.update_display_data.call_deferred()
	_a_Entries.add_child(instance)

func _on_Entry_pressed(p_entry: CallEditorSettingsMenuCallsEntry) -> void:
	entry_pressed.emit(p_entry)

func _on_Entry_delete_requested(p_entry: CallEditorSettingsMenuCallsEntry) -> void:
	p_entry.queue_free()

func _on_Menu_Types_entry_deleted(p_type: String) -> void:
	if p_type.is_empty():
		return
	
	for child: CallEditorSettingsMenuCallsEntry in _a_Entries.get_children():
		var child_data: Dictionary = child.get_data()
		var types: Array[String] = child_data["Types"]
		if types.has(p_type):
			types.erase(p_type)

func _on_Menu_Types_entry_text_changed(p_old_text: String, p_text: String) -> void:
	if p_old_text.is_empty() || p_text.is_empty():
		return
	
	for child: CallEditorSettingsMenuCallsEntry in _a_Entries.get_children():
		var child_data: Dictionary = child.get_data()
		var types: Array[String] = child_data["Types"]
		var idx: int = types.find(p_old_text)
		if idx != -1:
			types.remove_at(idx)
			types.push_back(p_text)
