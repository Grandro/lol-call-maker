extends CallEditorCallMenuEventsConditionEntryKeyEntryBase
class_name CallEditorCallMenuEventsConditionEntryDragon

const _a_LOC_ID: String = "CALL_EDITOR_CALL_EDIT_EVENTS_DRAGON_%s"
const _a_TYPES: Array[String] = ["Air", "Earth", "Fire", "Water", "Elder"]

@onready var _a_Type: HBoxContainer = get_node("Type")
@onready var _a_Type_Active: CheckBox = get_node("Type/Active")
@onready var _a_Type_Options = get_node("Type/Options")

var _a_type_idxs: Dictionary[String, int] = {}

func _ready() -> void:
	super()
	_create_types()
	
	_a_Type.hide()

func open() -> void:
	show()

func _create_types() -> void:
	for i: int in _a_TYPES.size():
		var type: String = _a_TYPES[i]
		_a_type_idxs[type] = i
		_a_Type_Options.add_item(tr(_a_LOC_ID % type.to_upper()))
		_a_Type_Options.set_item_metadata(i, type)

func set_data(p_data: Dictionary) -> void:
	_a_Active.set_pressed(p_data["Active"])
	_a_Type_Active.set_pressed(p_data["Type"]["Active"])
	var type: String = p_data["Type"]["Value"]
	var idx: int = _a_type_idxs[type]
	_a_Type_Options.select(idx)

func get_data() -> Dictionary:
	var data: Dictionary = {}
	data["Active"] = _a_Active.is_pressed()
	data["Type"] = {}
	data["Type"]["Active"] = _a_Type_Active.is_pressed()
	data["Type"]["Value"] = _a_Type_Options.get_selected_metadata()
	
	return data

func _on_Select_pressed() -> void:
	_a_Type.visible = !_a_Type.visible
