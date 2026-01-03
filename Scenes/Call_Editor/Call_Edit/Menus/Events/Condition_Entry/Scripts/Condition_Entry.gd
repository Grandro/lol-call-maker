extends VBoxContainer
class_name CallEditorCallMenuEventsConditionEntry

@onready var _a_Keys: OptionButton = get_node("Options/Keys")
@onready var _a_Show: Button = get_node("Options/Show")
@onready var _a_Delete: TextureButton = get_node("Options/Delete")
@onready var _a_Keys_VBox: VBoxContainer = get_node("Keys")

var _a_map_ID: String = ""
var _a_allowed_lanes: Dictionary[String, int] = {}
var _a_keys: Dictionary[String, CallEditorCallMenuEventsConditionEntryKeyEntryBase] = {}
var _a_selected_key: String
var _a_key_idxs: Dictionary[String, int] = {}

func _ready() -> void:
	_a_Keys.item_selected.connect(_on_Keys_item_selected)
	_a_Show.pressed.connect(_on_Show_pressed)
	_a_Delete.pressed.connect(_on_Delete_pressed)
	
	for child: CallEditorCallMenuEventsConditionEntryKeyEntryBase in _a_Keys_VBox.get_children():
		var key: String = child.get_name()
		_a_keys[key] = child
	_a_keys["Acer"].set_allowed_lanes(_a_allowed_lanes)
	_a_keys["Assisters"].set_allowed_lanes(_a_allowed_lanes)
	_a_keys["Killer"].set_allowed_lanes(_a_allowed_lanes)
	_a_keys["Recipient"].set_allowed_lanes(_a_allowed_lanes)
	_a_keys["Victim"].set_allowed_lanes(_a_allowed_lanes)
	_a_keys["Turret"].set_map_ID(_a_map_ID)
	_a_keys["Inhib"].set_map_ID(_a_map_ID)
	
	_create_events()

func _create_events() -> void:
	var data: Dictionary = Databases.get_data("Events")
	var keys: Array[String]; keys.assign(data.keys())
	for i: int in keys.size():
		var key: String = keys[i]
		var event_data: EventData = data[key]
		var text: String = tr(event_data.get_loc_id())
		var event_keys: Array[String] = event_data.get_keys()
		_a_Keys.add_item(text)
		_a_Keys.set_item_metadata(i, [key, event_keys])
		_a_key_idxs[key] = i
	
	_update()

func _update() -> void:
	var args: Array = _a_Keys.get_selected_metadata()
	var key: String = args[0]
	var event_keys: Array[String] = args[1]
	for child: CallEditorCallMenuEventsConditionEntryKeyEntryBase in _a_Keys_VBox.get_children():
		child.hide()
	
	for event_key: String in event_keys:
		var instance: CallEditorCallMenuEventsConditionEntryKeyEntryBase = _a_keys[event_key]
		instance.open()
	
	_a_selected_key = key

func set_map_ID(p_map_ID: String) -> void:
	_a_map_ID = p_map_ID

func set_allowed_lanes(p_allowed_lanes: Dictionary[String, int]) -> void:
	_a_allowed_lanes = p_allowed_lanes

func set_data(p_key: String, p_data: Dictionary) -> void:
	var idx: int = _a_key_idxs[p_key]
	_a_Keys.select(idx)
	for key: String in p_data:
		var instance: CallEditorCallMenuEventsConditionEntryKeyEntryBase = _a_keys[key]
		instance.set_data(p_data[key])
	
	_update()

func get_data() -> Dictionary:
	var data: Dictionary = {}
	for key: String in _a_keys:
		var instance: CallEditorCallMenuEventsConditionEntryKeyEntryBase = _a_keys[key]
		if instance.is_visible():
			data[key] = instance.get_data()
	
	return data

func get_selected_key() -> String:
	return _a_selected_key

func _on_Keys_item_selected(_p_idx: int) -> void:
	_update()

func _on_Show_pressed() -> void:
	var visible_: bool = _a_Keys_VBox.is_visible()
	if visible_:
		_a_Show.set_text(tr("SHOW"))
	else:
		_a_Show.set_text(tr("HIDE"))
	_a_Keys_VBox.set_visible(!visible_)

func _on_Delete_pressed() -> void:
	Messages.show_confirm(tr("CALL_EDITOR_CALL_EDIT_EVENTS_CONFIRM_DELETE"), _CB_Messages_Confirm)

func _CB_Messages_Confirm(p_response: String) -> void:
	if p_response == "Ok":
		queue_free()
