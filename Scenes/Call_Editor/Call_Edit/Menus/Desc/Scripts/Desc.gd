extends CallEditorCallEditMenuBase
class_name CallEditorCallMenuDesc

@onready var _a_ID_Select: IDSelect = get_node("VBox/ID_Select")

func open(p_entry_data: Dictionary, p_call_set: Dictionary) -> void:
	var data = p_entry_data["Desc"]
	if data.is_empty():
		_a_ID_Select.set_data_init(p_call_set)
	else:
		_a_ID_Select.set_data(data, p_call_set)
	
	super(p_entry_data, p_call_set)

func close() -> void:
	_a_entry_data["Desc"] = _a_ID_Select.get_data()
	super()
