extends CallEditorCallEditMenuBase
class_name CallEditorCallMenuMisc

const _a_TERRAIN_TYPES: Array[String] = ["Default", "Cloud", "Mountain", "Infernal", "Ocean"]

@onready var _a_Gold_Active: CheckBox = get_node("VBox/Scroll/VBox/Gold/0/Active")
@onready var _a_Gold_Select: Button = get_node("VBox/Scroll/VBox/Gold/0/Select")
@onready var _a_Gold_1: VBoxContainer = get_node("VBox/Scroll/VBox/Gold/1")
@onready var _a_Gold_Min_Active: CheckBox = get_node("VBox/Scroll/VBox/Gold/1/Min/Active")
@onready var _a_Gold_Min_Value: SpinBox = get_node("VBox/Scroll/VBox/Gold/1/Min/Value")
@onready var _a_Gold_Max_Active: CheckBox = get_node("VBox/Scroll/VBox/Gold/1/Max/Active")
@onready var _a_Gold_Max_Value: SpinBox = get_node("VBox/Scroll/VBox/Gold/1/Max/Value")
@onready var _a_Level_Active: CheckBox = get_node("VBox/Scroll/VBox/Level/0/Active")
@onready var _a_Level_Select: Button = get_node("VBox/Scroll/VBox/Level/0/Select")
@onready var _a_Level_1: VBoxContainer = get_node("VBox/Scroll/VBox/Level/1")
@onready var _a_Level_Min_Active: CheckBox = get_node("VBox/Scroll/VBox/Level/1/Min/Active")
@onready var _a_Level_Min_Value: SpinBox = get_node("VBox/Scroll/VBox/Level/1/Min/Value")
@onready var _a_Level_Max_Active: CheckBox = get_node("VBox/Scroll/VBox/Level/1/Max/Active")
@onready var _a_Level_Max_Value: SpinBox = get_node("VBox/Scroll/VBox/Level/1/Max/Value")
@onready var _a_Respawn_Active: CheckBox = get_node("VBox/Scroll/VBox/Respawn/0/Active")
@onready var _a_Respawn_Select: Button = get_node("VBox/Scroll/VBox/Respawn/0/Select")
@onready var _a_Respawn_1: VBoxContainer = get_node("VBox/Scroll/VBox/Respawn/1")
@onready var _a_Respawn_Min_Active: CheckBox = get_node("VBox/Scroll/VBox/Respawn/1/Min/Active")
@onready var _a_Respawn_Min_Value: SpinBox = get_node("VBox/Scroll/VBox/Respawn/1/Min/Value")
@onready var _a_Respawn_Max_Active: CheckBox = get_node("VBox/Scroll/VBox/Respawn/1/Max/Active")
@onready var _a_Respawn_Max_Value: SpinBox = get_node("VBox/Scroll/VBox/Respawn/1/Max/Value")
@onready var _a_Is_Dead_Active: CheckBox = get_node("VBox/Scroll/VBox/Is_Dead/0/Active")
@onready var _a_Is_Dead_Select: Button = get_node("VBox/Scroll/VBox/Is_Dead/0/Select")
@onready var _a_Is_Dead_1: HBoxContainer = get_node("VBox/Scroll/VBox/Is_Dead/1")
@onready var _a_Is_Dead_1_Active: CheckBox = get_node("VBox/Scroll/VBox/Is_Dead/1/Active")
@onready var _a_Is_Dead_1_Value: CheckBox = get_node("VBox/Scroll/VBox/Is_Dead/1/Value")
@onready var _a_Skin_ID_Active: CheckBox = get_node("VBox/Scroll/VBox/Skin_ID/0/Active")
@onready var _a_Skin_ID_Select: Button = get_node("VBox/Scroll/VBox/Skin_ID/0/Select")
@onready var _a_Skin_ID_1: HBoxContainer = get_node("VBox/Scroll/VBox/Skin_ID/1")
@onready var _a_Skin_ID_1_Active: CheckBox = get_node("VBox/Scroll/VBox/Skin_ID/1/Active")
@onready var _a_Skin_ID_1_Value: SpinBox = get_node("VBox/Scroll/VBox/Skin_ID/1/Value")
@onready var _a_Summ_Name_Active: CheckBox = get_node("VBox/Scroll/VBox/Summ_Name/0/Active")
@onready var _a_Summ_Name_Select: Button = get_node("VBox/Scroll/VBox/Summ_Name/0/Select")
@onready var _a_Summ_Name_1: HBoxContainer = get_node("VBox/Scroll/VBox/Summ_Name/1")
@onready var _a_Summ_Name_1_Active: CheckBox = get_node("VBox/Scroll/VBox/Summ_Name/1/Active")
@onready var _a_Summ_Name_1_Value: LineEdit = get_node("VBox/Scroll/VBox/Summ_Name/1/Value")
@onready var _a_Is_Bot_Active: CheckBox = get_node("VBox/Scroll/VBox/Is_Bot/0/Active")
@onready var _a_Is_Bot_Select: Button = get_node("VBox/Scroll/VBox/Is_Bot/0/Select")
@onready var _a_Is_Bot_1: HBoxContainer = get_node("VBox/Scroll/VBox/Is_Bot/1")
@onready var _a_Is_Bot_1_Active: CheckBox = get_node("VBox/Scroll/VBox/Is_Bot/1/Active")
@onready var _a_Is_Bot_1_Value: CheckBox = get_node("VBox/Scroll/VBox/Is_Bot/1/Value")
@onready var _a_Map_Terrain_Active: CheckBox = get_node("VBox/Scroll/VBox/Map_Terrain/0/Active")
@onready var _a_Map_Terrain_Select: Button = get_node("VBox/Scroll/VBox/Map_Terrain/0/Select")
@onready var _a_Map_Terrain_1: HBoxContainer = get_node("VBox/Scroll/VBox/Map_Terrain/1")
@onready var _a_Map_Terrain_1_Active: CheckBox = get_node("VBox/Scroll/VBox/Map_Terrain/1/Active")
@onready var _a_Map_Terrain_1_Value: OptionButton = get_node("VBox/Scroll/VBox/Map_Terrain/1/Value")

var _a_terrain_type_idxs: Dictionary[String, int] = {}

func _ready() -> void:
	_a_Gold_Select.pressed.connect(_on_Gold_Select_pressed)
	_a_Gold_Min_Value.value_changed.connect(_on_Gold_Min_value_changed)
	_a_Gold_Max_Value.value_changed.connect(_on_Gold_Max_value_changed)
	_a_Level_Select.pressed.connect(_on_Level_Select_pressed)
	_a_Level_Min_Value.value_changed.connect(_on_Level_Min_value_changed)
	_a_Level_Max_Value.value_changed.connect(_on_Level_Max_value_changed)
	_a_Respawn_Select.pressed.connect(_on_Respawn_Select_pressed)
	_a_Respawn_Min_Value.value_changed.connect(_on_Respawn_Min_value_changed)
	_a_Respawn_Max_Value.value_changed.connect(_on_Respawn_Max_value_changed)
	_a_Is_Dead_Select.pressed.connect(_on_Is_Dead_Select_pressed)
	_a_Skin_ID_Select.pressed.connect(_on_Skin_ID_Select_pressed)
	_a_Summ_Name_Select.pressed.connect(_on_Summ_Name_Select_pressed)
	_a_Is_Bot_Select.pressed.connect(_on_Is_Bot_Select_pressed)
	_a_Map_Terrain_Select.pressed.connect(_on_Map_Terrain_Select_pressed)
	
	# Create Terrain Options
	for i: int in _a_TERRAIN_TYPES.size():
		var type: String = _a_TERRAIN_TYPES[i]
		_a_terrain_type_idxs[type] = i
		_a_Map_Terrain_1_Value.add_item(type)
		_a_Map_Terrain_1_Value.set_item_metadata(i, type)
	
	_a_Gold_1.hide()
	_a_Level_1.hide()
	_a_Respawn_1.hide()
	_a_Is_Dead_1.hide()
	_a_Skin_ID_1.hide()
	_a_Summ_Name_1.hide()
	_a_Is_Bot_1.hide()
	_a_Map_Terrain_1.hide()

func open(p_entry_data: Dictionary, p_call_set: Dictionary) -> void:
	var data: Dictionary = p_entry_data["Misc"]
	
	_a_Gold_Active.set_pressed(data["Gold"]["Active"])
	_a_Gold_Min_Active.set_pressed(data["Gold"]["Min"]["Active"])
	_a_Gold_Min_Value.set_value(data["Gold"]["Min"]["Value"])
	_a_Gold_Max_Active.set_pressed(data["Gold"]["Max"]["Active"])
	_a_Gold_Max_Value.set_value(data["Gold"]["Max"]["Value"])
	
	_a_Level_Active.set_pressed(data["Level"]["Active"])
	_a_Level_Min_Active.set_pressed(data["Level"]["Min"]["Active"])
	_a_Level_Min_Value.set_value(data["Level"]["Min"]["Value"])
	_a_Level_Max_Active.set_pressed(data["Level"]["Max"]["Active"])
	_a_Level_Max_Value.set_value(data["Level"]["Max"]["Value"])
	
	_a_Respawn_Active.set_pressed(data["Respawn"]["Active"])
	_a_Respawn_Min_Active.set_pressed(data["Respawn"]["Min"]["Active"])
	_a_Respawn_Min_Value.set_value(data["Respawn"]["Min"]["Value"])
	_a_Respawn_Max_Active.set_pressed(data["Respawn"]["Max"]["Active"])
	_a_Respawn_Max_Value.set_value(data["Respawn"]["Max"]["Value"])
	
	_a_Is_Dead_Active.set_pressed(data["Is_Dead"]["Active"])
	_a_Is_Dead_1_Active.set_pressed(data["Is_Dead"]["Dead"]["Active"])
	_a_Is_Dead_1_Value.set_pressed(data["Is_Dead"]["Dead"]["Value"])
	
	_a_Skin_ID_Active.set_pressed(data["Skin_ID"]["Active"])
	_a_Skin_ID_1_Active.set_pressed(data["Skin_ID"]["ID"]["Active"])
	_a_Skin_ID_1_Value.set_value(data["Skin_ID"]["ID"]["Value"])
	
	_a_Summ_Name_Active.set_pressed(data["Summ_Name"]["Active"])
	_a_Summ_Name_1_Active.set_pressed(data["Summ_Name"]["Name"]["Active"])
	_a_Summ_Name_1_Value.set_text(data["Summ_Name"]["Name"]["Value"])
	
	_a_Is_Bot_Active.set_pressed(data["Is_Bot"]["Active"])
	_a_Is_Bot_1_Active.set_pressed(data["Is_Bot"]["Bot"]["Active"])
	_a_Is_Bot_1_Value.set_pressed(data["Is_Bot"]["Bot"]["Value"])
	
	_a_Map_Terrain_Active.set_pressed(data["Map_Terrain"]["Active"])
	_a_Map_Terrain_1_Active.set_pressed(data["Map_Terrain"]["Terrain"]["Active"])
	var terrain_type: String = data["Map_Terrain"]["Terrain"]["Value"]
	var terrain_type_idx: int = _a_terrain_type_idxs[terrain_type]
	_a_Map_Terrain_1_Value.select(terrain_type_idx)
	
	super(p_entry_data, p_call_set)

func close() -> void:
	var data: Dictionary = _a_entry_data["Misc"]
	
	data["Gold"]["Active"] = _a_Gold_Active.is_pressed()
	data["Gold"]["Min"]["Active"] = _a_Gold_Min_Active.is_pressed()
	data["Gold"]["Min"]["Value"] = _a_Gold_Min_Value.get_value()
	data["Gold"]["Max"]["Active"] = _a_Gold_Max_Active.is_pressed()
	data["Gold"]["Max"]["Value"] = _a_Gold_Max_Value.get_value()
	
	data["Level"]["Active"] = _a_Level_Active.is_pressed()
	data["Level"]["Min"]["Active"] = _a_Level_Min_Active.is_pressed()
	data["Level"]["Min"]["Value"] = _a_Level_Min_Value.get_value()
	data["Level"]["Max"]["Active"] = _a_Level_Max_Active.is_pressed()
	data["Level"]["Max"]["Value"] = _a_Level_Max_Value.get_value()
	
	data["Respawn"]["Active"] = _a_Respawn_Active.is_pressed()
	data["Respawn"]["Min"]["Active"] = _a_Respawn_Min_Active.is_pressed()
	data["Respawn"]["Min"]["Value"] = _a_Respawn_Min_Value.get_value()
	data["Respawn"]["Max"]["Active"] = _a_Respawn_Max_Active.is_pressed()
	data["Respawn"]["Max"]["Value"] = _a_Respawn_Max_Value.get_value()
	
	data["Is_Dead"]["Active"] = _a_Is_Dead_Active.is_pressed()
	data["Is_Dead"]["Dead"]["Active"] = _a_Is_Dead_1_Active.is_pressed()
	data["Is_Dead"]["Dead"]["Value"] = _a_Is_Dead_1_Value.is_pressed()
	
	data["Skin_ID"]["Active"] = _a_Skin_ID_Active.is_pressed()
	data["Skin_ID"]["ID"]["Active"] = _a_Skin_ID_1_Active.is_pressed()
	data["Skin_ID"]["ID"]["Value"] = _a_Skin_ID_1_Value.get_value()
	
	data["Summ_Name"]["Active"] = _a_Summ_Name_Active.is_pressed()
	data["Summ_Name"]["Name"]["Active"] = _a_Summ_Name_1_Active.is_pressed()
	data["Summ_Name"]["Name"]["Value"] = _a_Summ_Name_1_Value.get_text()
	
	data["Is_Bot"]["Active"] = _a_Is_Bot_Active.is_pressed()
	data["Is_Bot"]["Bot"]["Active"] = _a_Is_Bot_1_Active.is_pressed()
	data["Is_Bot"]["Bot"]["Value"] = _a_Is_Bot_1_Value.is_pressed()
	
	data["Map_Terrain"]["Active"] = _a_Map_Terrain_Active.is_pressed()
	data["Map_Terrain"]["Terrain"]["Active"] = _a_Map_Terrain_1_Active.is_pressed()
	data["Map_Terrain"]["Terrain"]["Value"] = _a_Map_Terrain_1_Value.get_selected_metadata()
	
	super()

func _on_Gold_Select_pressed() -> void:
	_a_Gold_1.visible = !_a_Gold_1.visible

func _on_Gold_Min_value_changed(p_value: float) -> void:
	var max_value: float = _a_Gold_Max_Value.get_value()
	if max_value < p_value:
		_a_Gold_Max_Value.set_value(p_value)

func _on_Gold_Max_value_changed(p_value: float) -> void:
	var min_value: float = _a_Gold_Min_Value.get_value()
	if min_value > p_value:
		_a_Gold_Min_Value.set_value(p_value)

func _on_Level_Select_pressed() -> void:
	_a_Level_1.visible = !_a_Level_1.visible

func _on_Level_Min_value_changed(p_value: float) -> void:
	var max_value: float = _a_Level_Max_Value.get_value()
	if max_value < p_value:
		_a_Level_Max_Value.set_value(p_value)

func _on_Level_Max_value_changed(p_value: float) -> void:
	var min_value: float = _a_Level_Min_Value.get_value()
	if min_value > p_value:
		_a_Level_Min_Value.set_value(p_value)

func _on_Respawn_Select_pressed() -> void:
	_a_Respawn_1.visible = !_a_Respawn_1.visible

func _on_Respawn_Min_value_changed(p_value: float) -> void:
	var max_value: float = _a_Respawn_Max_Value.get_value()
	if max_value < p_value:
		_a_Respawn_Max_Value.set_value(p_value)

func _on_Respawn_Max_value_changed(p_value: float) -> void:
	var min_value: float = _a_Respawn_Min_Value.get_value()
	if min_value > p_value:
		_a_Respawn_Min_Value.set_value(p_value)

func _on_Is_Dead_Select_pressed() -> void:
	_a_Is_Dead_1.visible = !_a_Is_Dead_1.visible

func _on_Skin_ID_Select_pressed() -> void:
	_a_Skin_ID_1.visible = !_a_Skin_ID_1.visible

func _on_Summ_Name_Select_pressed() -> void:
	_a_Summ_Name_1.visible = !_a_Summ_Name_1.visible

func _on_Is_Bot_Select_pressed() -> void:
	_a_Is_Bot_1.visible = !_a_Is_Bot_1.visible

func _on_Map_Terrain_Select_pressed() -> void:
	_a_Map_Terrain_1.visible = !_a_Map_Terrain_1.visible
