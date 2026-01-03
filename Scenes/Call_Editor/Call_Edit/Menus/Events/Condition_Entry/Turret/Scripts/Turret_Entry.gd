extends HBoxContainer
class_name CallEditorCallMenuEventsConditionEntryTurretEntry

@onready var _a_Desc: Label = get_node("Desc")

func set_desc(p_desc: String) -> void:
	_a_Desc.set_text(p_desc)
