extends CallEditorCallEditMenuBase
class_name CallEditorCallMenuChamps

@onready var _a_Conditions: CallEditorConditions = get_node("VBox/Scroll/Conditions")
@onready var _a_Champ_Select: CallEditorCallMenuChampsChampSelect = get_node("Champ_Select")

func _ready() -> void:
	_a_Conditions.entry_pressed.connect(_on_Conditions_entry_pressed)
	_a_Champ_Select.champ_selected.connect(_on_Champ_Select_champ_selected)
	
	_a_Champ_Select.hide()

func open(p_entry_data: Dictionary, p_call_set: Dictionary) -> void:
	var data: Dictionary = p_entry_data["Champs"]
	var allowed_lanes: Dictionary[String, int]; allowed_lanes.assign(p_call_set["Allowed_Lanes"])
	_a_Conditions.set_allowed_lanes(allowed_lanes)
	_a_Conditions.menu_opening(data["Conditions"], "Champs")
	
	super(p_entry_data, p_call_set)

func close() -> void:
	var data: Dictionary = _a_entry_data["Champs"]
	_a_Conditions.menu_closing(data["Conditions"])
	
	_a_Champ_Select.hide()
	super()

func _on_Conditions_entry_pressed(p_lane: String, p_excluded: Array[String]) -> void:
	_a_Champ_Select.open(p_lane, p_excluded)

func _on_Champ_Select_champ_selected(p_key: String, p_texture: Texture) -> void:
	_a_Conditions.set_entry_data(p_key, p_texture)
