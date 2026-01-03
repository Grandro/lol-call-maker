extends CallEditorCallMenuEventsConditionEntryKeyEntryBase
class_name CallEditorCallMenuEventsConditionEntryGameResult

const _a_LOC_ID: String = "CALL_EDITOR_CALL_EDIT_EVENTS_GAME_RESULT_%s"
const _a_RESULTS: Array[String] = ["Win", "Lose"]

@onready var _a_Result: HBoxContainer = get_node("Result")
@onready var _a_Result_Active: CheckBox = get_node("Result/Active")
@onready var _a_Result_Options: OptionButton = get_node("Result/Options")

var _a_result_idxs: Dictionary[String, int] = {}

func _ready() -> void:
	super()
	_create_results()
	
	_a_Result.hide()

func open() -> void:
	show()

func _create_results() -> void:
	for i: int in _a_RESULTS.size():
		var result: String = _a_RESULTS[i]
		_a_result_idxs[result] = i
		_a_Result_Options.add_item(tr(_a_LOC_ID % result.to_upper()))
		_a_Result_Options.set_item_metadata(i, result)

func set_data(p_data: Dictionary) -> void:
	_a_Active.set_pressed(p_data["Active"])
	_a_Result_Active.set_pressed(p_data["Result"]["Active"])
	var result: String = p_data["Result"]["Value"]
	var idx: int = _a_result_idxs[result]
	_a_Result_Options.select(idx)

func get_data() -> Dictionary:
	var data: Dictionary = {}
	data["Active"] = _a_Active.is_pressed()
	data["Result"] = {}
	data["Result"]["Active"] = _a_Result_Active.is_pressed()
	data["Result"]["Value"] = _a_Result_Options.get_selected_metadata()
	
	return data

func _on_Select_pressed() -> void:
	_a_Result.visible = !_a_Result.visible
