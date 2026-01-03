extends CallEditorCallMenuEventsConditionEntryKeyEntryBase
class_name CallEditorCallMenuEventsConditionEntryAcingTeam

const _a_LOC_ID: String = "CALL_EDITOR_CALL_EDIT_EVENTS_ACING_TEAM_%s"
const _a_TEAMS: Array[String] = ["Order", "Chaos"]

@onready var _a_Team: HBoxContainer = get_node("Team")
@onready var _a_Team_Active: CheckBox = get_node("Team/Active")
@onready var _a_Team_Options: OptionButton = get_node("Team/Options")

var _a_team_idxs: Dictionary[String, int] = {}

func _ready() -> void:
	super()
	_create_teams()
	
	_a_Team.hide()

func open() -> void:
	show()

func _create_teams() -> void:
	for i: int in _a_TEAMS.size():
		var team: String = _a_TEAMS[i]
		_a_team_idxs[team] = i
		_a_Team_Options.add_item(tr(_a_LOC_ID % team.to_upper()))
		_a_Team_Options.set_item_metadata(i, team)

func set_data(p_data: Dictionary) -> void:
	_a_Active.set_pressed(p_data["Active"])
	_a_Team_Active.set_pressed(p_data["Team"]["Active"])
	var team: String = p_data["Team"]["Value"]
	var idx: int = _a_team_idxs[team]
	_a_Team_Options.select(idx)

func get_data() -> Dictionary:
	var data: Dictionary = {}
	data["Active"] = _a_Active.is_pressed()
	data["Team"] = {}
	data["Team"]["Active"] = _a_Team_Active.is_pressed()
	data["Team"]["Value"] = _a_Team_Options.get_selected_metadata()
	
	return data

func _on_Select_pressed() -> void:
	_a_Team.visible = !_a_Team.visible
