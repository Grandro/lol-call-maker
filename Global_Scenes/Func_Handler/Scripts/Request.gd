extends Node
class_name FuncHandlerRequest

signal completed(p_response: Variant, p_cbs: Array[Callable])

var _a_request: String
var _a_cbs: Array[Callable] = []

func process(p_request: String) -> void:
	_a_request = p_request
	call(p_request)

func add_cb(p_cb: Callable) -> void:
	_a_cbs.push_back(p_cb)

# --------------------------------------
func League_Client_Status() -> void:
	var output: Array = []
	OS.execute("cmd.exe", ["/C", "wmic", "process", "where", "name='LeagueClientUx.exe'", "get", "commandLine"], output)
	
	var result: Array[String] = ["", ""]
	var regex: RegEx = RegEx.new()
	regex.compile("--remoting-auth-token=(?<password>[^ \\\"]+)")
	var res: RegExMatch = regex.search(output[0])
	if res: result[0] = res.get_string("password")
	
	regex.compile("--app-port=(?<port>\\d+)")
	res = regex.search(output[0])
	if res: result[1] = res.get_string("port")
	
	_completed(result)

func Is_Logged_In() -> void:
	HTTP_Handler.request("Is_Logged_In", _CB_Http_Handler_Is_Logged_In, "", [], true)
# --------------------------------------

func _CB_Http_Handler_Is_Logged_In(p_data: Variant) -> void:
	var logged_in: bool = false
	if typeof(p_data) == TYPE_DICTIONARY:
		if p_data["ready"]:
			logged_in = true
	
	_completed(logged_in)

func _completed(p_response) -> void:
	completed.emit(p_response, _a_cbs)
	queue_free()
