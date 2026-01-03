extends CallEditorCallEditMenuBase
class_name CallEditorCallMenuLanes

@onready var _a_Guaranteed_Lanes: LanesSelect = get_node("VBox/VBox/Guaranteed/Lanes")
@onready var _a_Rndm_Amount: SpinBox = get_node("VBox/VBox/Rndm/Heading/Value")
@onready var _a_Rndm_Lanes: LanesSelect = get_node("VBox/VBox/Rndm/Lanes")
@onready var _a_Include_Guaranteed: CheckButton = get_node("VBox/VBox/Rndm/Include_Guaranteed/Value")

func _ready() -> void:
	_a_Guaranteed_Lanes.lane_instantiated.connect(_on_Guaranteed_Lanes_lane_instantiated)
	_a_Rndm_Lanes.lane_instantiated.connect(_on_Rndm_Lanes_lane_instantiated)
	_a_Rndm_Lanes.lanes_amount_changed.connect(_on_Rndm_Lanes_lanes_amount_changed)

func open(p_entry_data: Dictionary, p_call_set: Dictionary) -> void:
	var data: Dictionary = p_entry_data["Lanes"]
	var allowed_lanes: Dictionary[String, int]; allowed_lanes.assign(p_call_set["Allowed_Lanes"])
	_a_Guaranteed_Lanes.set_allowed_lanes(allowed_lanes)
	_a_Guaranteed_Lanes.set_data(data["Guaranteed"]["Lanes"])
	_a_Rndm_Lanes.set_allowed_lanes(allowed_lanes)
	_a_Rndm_Lanes.set_data(data["Rndm"]["Lanes"])
	_a_Include_Guaranteed.set_pressed(data["Rndm"]["Include_Guaranteed"])
	_update_rndm_amount()
	_a_Rndm_Amount.set_value(data["Rndm"]["Amount"])
	
	super(p_entry_data, p_call_set)

func close() -> void:
	var data: Dictionary = _a_entry_data["Lanes"]
	data["Guaranteed"]["Lanes"] = _a_Guaranteed_Lanes.get_data()
	data["Rndm"]["Lanes"] = _a_Rndm_Lanes.get_data()
	data["Rndm"]["Amount"] = _a_Rndm_Amount.get_value()
	data["Rndm"]["Include_Guaranteed"] = _a_Include_Guaranteed.is_pressed()
	
	_a_Guaranteed_Lanes.delete_lanes()
	_a_Rndm_Lanes.delete_lanes()
	super()

func _update_rndm_amount() -> void:
	var rndm_lanes_amount: int = _a_Rndm_Lanes.get_lanes_amount()
	if rndm_lanes_amount > 0:
		_a_Rndm_Amount.set_min(1)
	else:
		_a_Rndm_Amount.set_min(0)
	_a_Rndm_Amount.set_max(rndm_lanes_amount)

func _on_Guaranteed_Lanes_lane_instantiated(p_lane: String) -> void:
	if _a_Rndm_Lanes.has_lane(p_lane):
		_a_Rndm_Lanes.delete_lane(p_lane)

func _on_Rndm_Lanes_lane_instantiated(p_lane: String) -> void:
	if _a_Guaranteed_Lanes.has_lane(p_lane):
		_a_Guaranteed_Lanes.delete_lane(p_lane)

func _on_Rndm_Lanes_lanes_amount_changed() -> void:
	_update_rndm_amount()
