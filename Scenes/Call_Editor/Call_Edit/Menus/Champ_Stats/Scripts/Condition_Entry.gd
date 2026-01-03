extends HBoxContainer
class_name CallEditorCallMenuChampStatsConditionEntry

@onready var _a_Key: OptionButton = get_node("Key")
@onready var _a_VBox: VBoxContainer = get_node("VBox")
@onready var _a_Min_Active: CheckBox = get_node("VBox/Min/Active")
@onready var _a_Min_Value: DebugFloatEdit = get_node("VBox/Min/Value")
@onready var _a_Max_Active: CheckBox = get_node("VBox/Max/Active")
@onready var _a_Max_Value: DebugFloatEdit = get_node("VBox/Max/Value")
@onready var _a_Options: OptionButton = get_node("Options")
@onready var _a_Delete: TextureButton = get_node("Delete")

var _a_type: String
var _a_keys: Dictionary[String, int] = {}
var _a_options: Dictionary[String, int] = {}

func _ready() -> void:
	_a_Key.item_selected.connect(_on_Key_item_selected)
	_a_Min_Active.toggled.connect(_on_Min_Active_toggled)
	_a_Max_Active.toggled.connect(_on_Max_Active_toggled)
	_a_Delete.pressed.connect(_on_Delete_pressed)
	
	_a_Min_Value.set_editable(_a_Min_Active.is_pressed())
	_a_Max_Value.set_editable(_a_Max_Active.is_pressed())
	
	_create_types()

func _create_types() -> void:
	var data: Dictionary = Databases.get_data("Champ_Stats")
	var keys: Array[String]; keys.assign(data.keys())
	for i: int in keys.size():
		var key: String = keys[i]
		var champ_stat_data: ChampStatData = data[key]
		var text: String = tr(champ_stat_data.get_loc_id())
		var type: String = champ_stat_data.get_type()
		_a_Key.add_item(text)
		
		match type:
			"Float":
				_a_Key.set_item_metadata(i, [key, type])
			"Option":
				var values: Array[String] = champ_stat_data.get_values()
				_a_Key.set_item_metadata(i, [key, type, values])
		
		_a_keys[key] = i
	
	_update_type(0)

func _update_type(p_idx: int) -> void:
	var args: Array = _a_Key.get_item_metadata(p_idx)
	var type: String = args[1]
	match type:
		"Float": 
			_a_VBox.show()
			_a_Options.hide()
		"Option":
			_a_Options.show()
			_a_VBox.hide()
			var values: Array[String] = args[2]
			_create_options(values)
	
	_a_type = type

func _create_options(p_values: Array[String]) -> void:
	_a_Options.clear()
	for i: int in p_values.size():
		var value: String = p_values[i]
		_a_Options.add_item(value.capitalize())
		_a_Options.set_item_metadata(i, value)
		
		_a_options[value] = i

func select_key(p_key: String) -> void:
	var idx: int = _a_keys[p_key]
	_a_Key.select(idx)
	_update_type(idx)

func select_option(p_option: String) -> void:
	var idx: int = _a_options[p_option]
	_a_Options.select(idx)

func set_min_active(p_active: bool) -> void:
	_a_Min_Active.set_pressed(p_active)

func set_min_value(p_value: float) -> void:
	_a_Min_Value.set_value(p_value)

func set_max_active(p_active: bool) -> void:
	_a_Max_Active.set_pressed(p_active)

func set_max_value(p_value: float) -> void:
	_a_Max_Value.set_value(p_value)

func get_key() -> String:
	var args: Array = _a_Key.get_selected_metadata()
	var key: String = args[0]
	
	return key

func get_min_active() -> bool:
	return _a_Min_Active.is_pressed()

func get_min_value() -> float:
	return _a_Min_Value.get_value()

func get_max_active() -> bool:
	return _a_Max_Active.is_pressed()

func get_max_value() -> float:
	return _a_Max_Value.get_value()

func get_option() -> String:
	return _a_Options.get_selected_metadata()

func get_type() -> String:
	return _a_type

func _on_Key_item_selected(p_idx: int) -> void:
	_update_type(p_idx)

func _on_Min_Active_toggled(p_pressed: bool) -> void:
	_a_Min_Value.set_editable(p_pressed)

func _on_Max_Active_toggled(p_pressed: bool) -> void:
	_a_Max_Value.set_editable(p_pressed)

func _on_Delete_pressed() -> void:
	queue_free()
