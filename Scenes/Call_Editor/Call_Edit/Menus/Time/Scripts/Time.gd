extends CallEditorCallEditMenuBase
class_name CallEditorCallMenuTime

@onready var _a_Whole_Game: CheckButton = get_node("VBox/Scroll/VBox/Whole_Game/Value")
@onready var _a_Time: MinMaxTimeInput = get_node("VBox/Scroll/VBox/Time")
@onready var _a_Completion: CheckButton = get_node("VBox/Scroll/VBox/Completion/Value")
@onready var _a_Duration: MinMaxTimeInput = get_node("VBox/Scroll/VBox/Duration")

func _ready() -> void:
	_a_Whole_Game.pressed.connect(_on_Whole_Game_pressed)
	_a_Completion.pressed.connect(_on_Completion_pressed)

func open(p_entry_data: Dictionary, p_call_set: Dictionary) -> void:
	var data: Dictionary = p_entry_data["Time"]
	_a_Whole_Game.set_pressed(data["Whole_Game"])
	_a_Time.set_data(data["Time"])
	_a_Completion.set_pressed(data["Completion"])
	_a_Duration.set_data(data["Duration"])
	
	_update_whole_game()
	_update_completion()
	
	super(p_entry_data, p_call_set)

func close() -> void:
	var data: Dictionary = _a_entry_data["Time"]
	data["Whole_Game"] = _a_Whole_Game.is_pressed()
	data["Time"] = _a_Time.get_data()
	data["Completion"] = _a_Completion.is_pressed()
	data["Duration"] = _a_Duration.get_data()

	super()

func _update_whole_game() -> void:
	var pressed: bool = _a_Whole_Game.is_pressed()
	_a_Time.set_visible(!pressed)

func _update_completion() -> void:
	var pressed: bool = _a_Completion.is_pressed()
	_a_Duration.set_visible(pressed)

func _on_Whole_Game_pressed() -> void:
	_update_whole_game()

func _on_Completion_pressed() -> void:
	_update_completion()
