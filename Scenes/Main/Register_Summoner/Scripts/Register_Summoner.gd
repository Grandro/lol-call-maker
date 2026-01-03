extends Control
class_name MainRegisterSummoner

signal succeeded()
signal failed()

@onready var _a_Heading: Label = get_node("Background/VBox/Heading")
@onready var _a_Error: Label = get_node("Background/VBox/Error")
@onready var _a_Heading_Timer: Timer = get_node("Heading_Timer")
@onready var _a_Register_Timer: Timer = get_node("Register_Timer")

var _a_search_count: int = 0
var _a_state: String = "Searching"

func _ready() -> void:
	_a_Heading_Timer.timeout.connect(_on_Heading_Timer_timeout)
	_a_Register_Timer.timeout.connect(_on_Register_Timer_timeout)
	
	_try_register()
	_update_heading()

func _try_register() -> void:
	Func_Handler.request("League_Client_Status", _CB_Func_Handler_League_Client_Status)

func _update_heading() -> void:
	if _a_state == "Found":
		_a_Heading.set_text(tr("REGISTERSUMMONER_HEADING_FOUND"))
	else:
		var base_text: String = tr("REGISTERSUMMONER_HEADING_SEARCHING")
		match _a_search_count:
			0: _a_Heading.set_text(base_text)
			1: _a_Heading.set_text(base_text + ".")
			2: _a_Heading.set_text(base_text + "..")
			3: _a_Heading.set_text(base_text + "...")
		_a_search_count = (_a_search_count + 1) % 4

func _update_state(p_state):
	match p_state:
		"Failed":
			_a_Error.set_text(tr("REGISTERSUMMONER_ERROR_LEAGUECLIENTNOTFOUND"))
			_a_Error.show()
			
			failed.emit()
			_a_state = "Searching"
		"Not_Logged_In":
			_a_Error.set_text(tr("REGISTERSUMMONER_ERROR_NOTLOGGEDIN"))
			_a_Error.show()
			
			failed.emit()
			_a_state = "Found"
		"Logged_In":
			_a_Error.set_text("")
			_a_Error.hide()
			
			succeeded.emit()
			_a_state = "Found"

func _on_Heading_Timer_timeout() -> void:
	_update_heading()

func _on_Register_Timer_timeout() -> void:
	_try_register()

func _CB_Func_Handler_League_Client_Status(p_response: Array[String]) -> void:
	var league_password: String = p_response[0]
	var league_port: String = p_response[1]
	Global.set_league_password(league_password)
	Global.set_league_port(league_port)
	if league_password.is_empty() || league_port.is_empty():
		_update_state("Failed")
		return
	
	Func_Handler.request("Is_Logged_In", _CB_Func_Handler_Is_Logged_In)

func _CB_Func_Handler_Is_Logged_In(p_logged_in: bool) -> void:
	if p_logged_in:
		_update_state("Logged_In")
	else:
		_update_state("Not_Logged_In")
