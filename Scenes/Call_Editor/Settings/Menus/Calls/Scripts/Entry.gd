extends MarginContainer
class_name CallEditorSettingsMenuCallsEntry

signal delete_requested()
signal select_pressed()

const _a_DATETIME_TEXT: String = "%s.%s.%s"
const _a_TIME_TEXT: String = "%s:%s"

@onready var _a_Select: Button = get_node("Select")
@onready var _a_Name_Text: Label = get_node("Margin/Contents/Scroll/Name")
@onready var _a_Created_Text: Label = get_node("Margin/Contents/Created")
@onready var _a_Changed_Text: Label = get_node("Margin/Contents/Changed")
@onready var _a_Lanes_Text: Label = get_node("Margin/Contents/Lanes")
@onready var _a_Delete: TextureButton = get_node("Margin/Contents/Delete")

var _a_data: Dictionary = {}
var _a_localization: Dictionary = {}

func _ready() -> void:
	_a_Select.pressed.connect(_on_Select_pressed)
	_a_Delete.pressed.connect(_on_Delete_pressed)

func update_display_data() -> void:
	var name_data: Dictionary = _a_data["Name"]
	var name_text: String = "-"
	if name_data.is_empty() || name_data["ID"].is_empty():
		_a_Name_Text.set_horizontal_alignment(HORIZONTAL_ALIGNMENT_CENTER)
	else:
		_a_Name_Text.set_horizontal_alignment(HORIZONTAL_ALIGNMENT_LEFT)
		var locale: String = TranslationServer.get_locale()
		var name_ID: String = name_data["ID"]
		name_text = _a_localization[name_ID][locale]
	
	var datetime_created: Dictionary = Time.get_datetime_dict_from_unix_time(_a_data["Created"])
	var datetime_changed: Dictionary = Time.get_datetime_dict_from_unix_time(_a_data["Changed"])
	var created_text: String = _datetime_to_text(datetime_created)
	var changed_text: String = _datetime_to_text(datetime_changed)
	if _a_data["Created"] == _a_data["Changed"]:
		changed_text = "-"
	
	var guaranteed: Array[String]; guaranteed.assign(_a_data["Lanes"]["Guaranteed"]["Lanes"]["Lanes"].keys())
	var rndm: Array[String]; rndm.assign(_a_data["Lanes"]["Rndm"]["Lanes"]["Lanes"].keys())
	var lanes_text: String = _lanes_to_text(guaranteed, rndm)
	
	_a_Name_Text.set_text(name_text)
	_a_Created_Text.set_text(created_text)
	_a_Changed_Text.set_text(changed_text)
	_a_Lanes_Text.set_text(lanes_text)

func _lanes_to_text(p_guaranteed: Array[String], p_rndm: Array[String]) -> String:
	var text: String = ""
	for i: int in p_guaranteed.size():
		var lane: String = p_guaranteed[i]
		if i == p_guaranteed.size() - 1:
			text += tr(lane.to_upper()) + " "
		else:
			text += tr(lane.to_upper()) + ", "
	
	if p_rndm.size() > 0:
		text += "("
		for i: int in p_rndm.size():
			var lane: String = p_rndm[i]
			if i == p_rndm.size() - 1:
				text += tr(lane.to_upper())
			else:
				text += tr(lane.to_upper()) + ", "
		text += ")"
	
	return text

func _minutes_to_seconds(p_minutes: int) -> int:
	return p_minutes * 60

func _datetime_to_text(p_datetime: Dictionary) -> String:
	var date: Dictionary = Time.get_date_dict_from_system()
	var same_date: bool = false
	var text: String
	
	if date["year"] == p_datetime["year"]:
		if date["month"] == p_datetime["month"]:
			if date["day"] == p_datetime["day"]:
				same_date = true
	
	if same_date:
		# Show Hours:Minutes
		var hours: String = str(p_datetime["hour"]).pad_zeros(2)
		var minutes: String = str(p_datetime["minute"]).pad_zeros(2)
		text = _a_TIME_TEXT % [hours, minutes]
	else:
		# Show Day.Month.Year
		var day: String = str(p_datetime["day"]).pad_zeros(2)
		var month: String = str(p_datetime["month"]).pad_zeros(2)
		var year: String = str(p_datetime["year"])
		text = _a_DATETIME_TEXT % [day, month, year]
	
	return text

func set_data(p_data: Dictionary) -> void:
	if p_data.is_empty():
		p_data = _get_init_data()
	_a_data = p_data

func get_data() -> Dictionary:
	return _a_data

func set_localization(p_localization: Dictionary) -> void:
	_a_localization = p_localization

func _get_init_data() -> Dictionary:
	var data: Dictionary = {}
	var unix_seconds: float = Time.get_unix_time_from_system()
	var time_zone_info: Dictionary = Time.get_time_zone_from_system()
	var bias: int = time_zone_info["bias"]
	var bias_seconds: int = _minutes_to_seconds(bias)
	var datetime_seconds: float = unix_seconds + bias_seconds
	
	data["Created"] = datetime_seconds
	data["Changed"] = datetime_seconds
	data["Valid_Lanes"] = []
	
	data["Name"] = {}
	data["Desc"] = {}
	
	data["Lanes"] = {}
	data["Lanes"]["Guaranteed"] = {}
	data["Lanes"]["Guaranteed"]["Lanes"] = {}
	data["Lanes"]["Guaranteed"]["Lanes"]["Lanes"] = {}
	data["Lanes"]["Rndm"] = {}
	data["Lanes"]["Rndm"]["Lanes"] = {}
	data["Lanes"]["Rndm"]["Lanes"]["Lanes"] = {}
	data["Lanes"]["Rndm"]["Amount"] = 0
	data["Lanes"]["Rndm"]["Include_Guaranteed"] = false
	
	data["Time"] = {}
	data["Time"]["Whole_Game"] = true
	data["Time"]["Time"] = {}
	data["Time"]["Time"]["Min"] = {}
	data["Time"]["Time"]["Min"]["Active"] = true
	data["Time"]["Time"]["Min"]["Value"] = -1
	data["Time"]["Time"]["Max"] = {}
	data["Time"]["Time"]["Max"]["Active"] = true
	data["Time"]["Time"]["Max"]["Value"] = -1
	data["Time"]["Completion"] = false
	data["Time"]["Duration"] = {}
	data["Time"]["Duration"]["Min"] = {}
	data["Time"]["Duration"]["Min"]["Active"] = true
	data["Time"]["Duration"]["Min"]["Value"] = -1
	data["Time"]["Duration"]["Max"] = {}
	data["Time"]["Duration"]["Max"]["Active"] = true
	data["Time"]["Duration"]["Max"]["Value"] = -1
	
	data["Audio"] = {}
	data["Audio"]["Start"] = {}
	data["Audio"]["End"] = {}
	
	data["Types"] = []
	
	data["Champs"] = {}
	data["Champs"]["Conditions"] = {}
	data["Champs"]["Conditions"]["Active"] = false
	data["Champs"]["Conditions"]["Game"] = {}
	data["Champs"]["Conditions"]["Game"]["Needed"] = []
	data["Champs"]["Conditions"]["Game"]["Needed_Lanes"] = {}
	data["Champs"]["Conditions"]["Game"]["Needed_Lanes"]["Lanes"] = {}
	data["Champs"]["Conditions"]["Game"]["Needed_Lanes"]["Only_Affected"] = false
	data["Champs"]["Conditions"]["Game"]["Forbidden"] = []
	data["Champs"]["Conditions"]["Game"]["Forbidden_Lanes"] = {}
	data["Champs"]["Conditions"]["Game"]["Forbidden_Lanes"]["Lanes"] = {}
	data["Champs"]["Conditions"]["Game"]["Forbidden_Lanes"]["Only_Affected"] = false
	data["Champs"]["Conditions"]["My"] = {}
	data["Champs"]["Conditions"]["My"]["Needed"] = []
	data["Champs"]["Conditions"]["My"]["Needed_Lanes"] = {}
	data["Champs"]["Conditions"]["My"]["Needed_Lanes"]["Lanes"] = {}
	data["Champs"]["Conditions"]["My"]["Needed_Lanes"]["Only_Affected"] = false
	data["Champs"]["Conditions"]["My"]["Forbidden"] = []
	data["Champs"]["Conditions"]["My"]["Forbidden_Lanes"] = {}
	data["Champs"]["Conditions"]["My"]["Forbidden_Lanes"]["Lanes"] = {}
	data["Champs"]["Conditions"]["My"]["Forbidden_Lanes"]["Only_Affected"] = false
	data["Champs"]["Conditions"]["Their"] = {}
	data["Champs"]["Conditions"]["Their"]["Needed"] = []
	data["Champs"]["Conditions"]["Their"]["Needed_Lanes"] = {}
	data["Champs"]["Conditions"]["Their"]["Needed_Lanes"]["Lanes"] = {}
	data["Champs"]["Conditions"]["Their"]["Needed_Lanes"]["Only_Affected"] = false
	data["Champs"]["Conditions"]["Their"]["Forbidden"] = []
	data["Champs"]["Conditions"]["Their"]["Forbidden_Lanes"] = {}
	data["Champs"]["Conditions"]["Their"]["Forbidden_Lanes"]["Lanes"] = {}
	data["Champs"]["Conditions"]["Their"]["Forbidden_Lanes"]["Only_Affected"] = false
	
	data["Items"] = {}
	data["Items"]["Conditions"] = {}
	data["Items"]["Conditions"]["Active"] = false
	data["Items"]["Conditions"]["Game"] = {}
	data["Items"]["Conditions"]["Game"]["Needed"] = []
	data["Items"]["Conditions"]["Game"]["Needed_Lanes"] = {}
	data["Items"]["Conditions"]["Game"]["Needed_Lanes"]["Lanes"] = {}
	data["Items"]["Conditions"]["Game"]["Needed_Lanes"]["Only_Affected"] = false
	data["Items"]["Conditions"]["Game"]["Forbidden"] = []
	data["Items"]["Conditions"]["Game"]["Forbidden_Lanes"] = {}
	data["Items"]["Conditions"]["Game"]["Forbidden_Lanes"]["Lanes"] = {}
	data["Items"]["Conditions"]["Game"]["Forbidden_Lanes"]["Only_Affected"] = false
	data["Items"]["Conditions"]["My"] = {}
	data["Items"]["Conditions"]["My"]["Needed"] = []
	data["Items"]["Conditions"]["My"]["Needed_Lanes"] = {}
	data["Items"]["Conditions"]["My"]["Needed_Lanes"]["Lanes"] = {}
	data["Items"]["Conditions"]["My"]["Needed_Lanes"]["Only_Affected"] = false
	data["Items"]["Conditions"]["My"]["Forbidden"] = []
	data["Items"]["Conditions"]["My"]["Forbidden_Lanes"] = {}
	data["Items"]["Conditions"]["My"]["Forbidden_Lanes"]["Lanes"] = {}
	data["Items"]["Conditions"]["My"]["Forbidden_Lanes"]["Only_Affected"] = false
	data["Items"]["Conditions"]["Their"] = {}
	data["Items"]["Conditions"]["Their"]["Needed"] = []
	data["Items"]["Conditions"]["Their"]["Needed_Lanes"] = {}
	data["Items"]["Conditions"]["Their"]["Needed_Lanes"]["Lanes"] = {}
	data["Items"]["Conditions"]["Their"]["Needed_Lanes"]["Only_Affected"] = false
	data["Items"]["Conditions"]["Their"]["Forbidden"] = []
	data["Items"]["Conditions"]["Their"]["Forbidden_Lanes"] = {}
	data["Items"]["Conditions"]["Their"]["Forbidden_Lanes"]["Lanes"] = {}
	data["Items"]["Conditions"]["Their"]["Forbidden_Lanes"]["Only_Affected"] = false
	data["Items"]["Buy"] = {}
	data["Items"]["Buy"]["Active"] = false
	data["Items"]["Buy"]["Buy"] = []
	data["Items"]["Buy"]["Sell"] = []
	data["Items"]["Activate"] = {}
	data["Items"]["Activate"]["Active"] = false
	data["Items"]["Activate"]["Activate"] = []
	
	data["Summ_Spells"] = {}
	data["Summ_Spells"]["Conditions"] = {}
	data["Summ_Spells"]["Conditions"]["Active"] = false
	data["Summ_Spells"]["Conditions"]["Game"] = {}
	data["Summ_Spells"]["Conditions"]["Game"]["Needed"] = []
	data["Summ_Spells"]["Conditions"]["Game"]["Needed_Lanes"] = {}
	data["Summ_Spells"]["Conditions"]["Game"]["Needed_Lanes"]["Lanes"] = {}
	data["Summ_Spells"]["Conditions"]["Game"]["Needed_Lanes"]["Only_Affected"] = false
	data["Summ_Spells"]["Conditions"]["Game"]["Forbidden"] = []
	data["Summ_Spells"]["Conditions"]["Game"]["Forbidden_Lanes"] = {}
	data["Summ_Spells"]["Conditions"]["Game"]["Forbidden_Lanes"]["Lanes"] = {}
	data["Summ_Spells"]["Conditions"]["Game"]["Forbidden_Lanes"]["Only_Affected"] = false
	data["Summ_Spells"]["Conditions"]["My"] = {}
	data["Summ_Spells"]["Conditions"]["My"]["Needed"] = []
	data["Summ_Spells"]["Conditions"]["My"]["Needed_Lanes"] = {}
	data["Summ_Spells"]["Conditions"]["My"]["Needed_Lanes"]["Lanes"] = {}
	data["Summ_Spells"]["Conditions"]["My"]["Needed_Lanes"]["Only_Affected"] = false
	data["Summ_Spells"]["Conditions"]["My"]["Forbidden"] = []
	data["Summ_Spells"]["Conditions"]["My"]["Forbidden_Lanes"] = {}
	data["Summ_Spells"]["Conditions"]["My"]["Forbidden_Lanes"]["Lanes"] = {}
	data["Summ_Spells"]["Conditions"]["My"]["Forbidden_Lanes"]["Only_Affected"] = false
	data["Summ_Spells"]["Conditions"]["Their"] = {}
	data["Summ_Spells"]["Conditions"]["Their"]["Needed"] = []
	data["Summ_Spells"]["Conditions"]["Their"]["Needed_Lanes"] = {}
	data["Summ_Spells"]["Conditions"]["Their"]["Needed_Lanes"]["Lanes"] = {}
	data["Summ_Spells"]["Conditions"]["Their"]["Needed_Lanes"]["Only_Affected"] = false
	data["Summ_Spells"]["Conditions"]["Their"]["Forbidden"] = []
	data["Summ_Spells"]["Conditions"]["Their"]["Forbidden_Lanes"] = {}
	data["Summ_Spells"]["Conditions"]["Their"]["Forbidden_Lanes"]["Lanes"] = {}
	data["Summ_Spells"]["Conditions"]["Their"]["Forbidden_Lanes"]["Only_Affected"] = false
	data["Summ_Spells"]["Activate"] = {}
	data["Summ_Spells"]["Activate"]["Active"] = false
	data["Summ_Spells"]["Activate"]["Activate"] = []
	
	data["Abilities"] = {}
	data["Abilities"]["Activate"] = {}
	data["Abilities"]["Activate"]["Active"] = false
	data["Abilities"]["Activate"]["Q"] = false
	data["Abilities"]["Activate"]["W"] = false
	data["Abilities"]["Activate"]["E"] = false
	data["Abilities"]["Activate"]["R"] = false
	data["Abilities"]["Level"] = {}
	data["Abilities"]["Level"]["Active"] = false
	data["Abilities"]["Level"]["Q"] = {}
	data["Abilities"]["Level"]["Q"]["Min"] = {}
	data["Abilities"]["Level"]["Q"]["Min"]["Value"] = 0
	data["Abilities"]["Level"]["Q"]["Min"]["Active"] = false
	data["Abilities"]["Level"]["Q"]["Max"] = {}
	data["Abilities"]["Level"]["Q"]["Max"]["Value"] = 0
	data["Abilities"]["Level"]["Q"]["Max"]["Active"] = false
	data["Abilities"]["Level"]["W"] = {}
	data["Abilities"]["Level"]["W"]["Min"] = {}
	data["Abilities"]["Level"]["W"]["Min"]["Value"] = 0
	data["Abilities"]["Level"]["W"]["Min"]["Active"] = false
	data["Abilities"]["Level"]["W"]["Max"] = {}
	data["Abilities"]["Level"]["W"]["Max"]["Value"] = 0
	data["Abilities"]["Level"]["W"]["Max"]["Active"] = false
	data["Abilities"]["Level"]["E"] = {}
	data["Abilities"]["Level"]["E"]["Min"] = {}
	data["Abilities"]["Level"]["E"]["Min"]["Value"] = 0
	data["Abilities"]["Level"]["E"]["Min"]["Active"] = false
	data["Abilities"]["Level"]["E"]["Max"] = {}
	data["Abilities"]["Level"]["E"]["Max"]["Value"] = 0
	data["Abilities"]["Level"]["E"]["Max"]["Active"] = false
	data["Abilities"]["Level"]["R"] = {}
	data["Abilities"]["Level"]["R"]["Min"] = {}
	data["Abilities"]["Level"]["R"]["Min"]["Value"] = 0
	data["Abilities"]["Level"]["R"]["Min"]["Active"] = false
	data["Abilities"]["Level"]["R"]["Max"] = {}
	data["Abilities"]["Level"]["R"]["Max"]["Value"] = 0
	data["Abilities"]["Level"]["R"]["Max"]["Active"] = false
	
	data["Champ_Stats"] = []
	
	data["Runes"] = {}
	data["Runes"]["Left"] = {}
	data["Runes"]["Left"]["Tree"] = -1
	data["Runes"]["Left"]["0"] = -1
	data["Runes"]["Left"]["1"] = -1
	data["Runes"]["Left"]["2"] = -1
	data["Runes"]["Left"]["3"] = -1
	data["Runes"]["Right"] = {}
	data["Runes"]["Right"]["Tree"] = -1
	data["Runes"]["Right"]["0"] = -1
	data["Runes"]["Right"]["1"] = -1
	data["Runes"]["Stats"] = {}
	data["Runes"]["Stats"]["0"] = -1
	data["Runes"]["Stats"]["1"] = -1
	data["Runes"]["Stats"]["2"] = -1
	
	data["Events"] = []
	
	data["Score"] = {}
	data["Score"]["Kills"] = {}
	data["Score"]["Kills"]["Active"] = false
	data["Score"]["Kills"]["Min"] = {}
	data["Score"]["Kills"]["Min"]["Active"] = false
	data["Score"]["Kills"]["Min"]["Value"] = 0
	data["Score"]["Kills"]["Max"] = {}
	data["Score"]["Kills"]["Max"]["Active"] = false
	data["Score"]["Kills"]["Max"]["Value"] = 0
	data["Score"]["Deaths"] = {}
	data["Score"]["Deaths"]["Active"] = false
	data["Score"]["Deaths"]["Min"] = {}
	data["Score"]["Deaths"]["Min"]["Active"] = false
	data["Score"]["Deaths"]["Min"]["Value"] = 0
	data["Score"]["Deaths"]["Max"] = {}
	data["Score"]["Deaths"]["Max"]["Active"] = false
	data["Score"]["Deaths"]["Max"]["Value"] = 0
	data["Score"]["Assists"] = {}
	data["Score"]["Assists"]["Active"] = false
	data["Score"]["Assists"]["Min"] = {}
	data["Score"]["Assists"]["Min"]["Active"] = false
	data["Score"]["Assists"]["Min"]["Value"] = 0
	data["Score"]["Assists"]["Max"] = {}
	data["Score"]["Assists"]["Max"]["Active"] = false
	data["Score"]["Assists"]["Max"]["Value"] = 0
	data["Score"]["Creep_Score"] = {}
	data["Score"]["Creep_Score"]["Active"] = false
	data["Score"]["Creep_Score"]["Min"] = {}
	data["Score"]["Creep_Score"]["Min"]["Active"] = false
	data["Score"]["Creep_Score"]["Min"]["Value"] = 0
	data["Score"]["Creep_Score"]["Max"] = {}
	data["Score"]["Creep_Score"]["Max"]["Active"] = false
	data["Score"]["Creep_Score"]["Max"]["Value"] = 0
	data["Score"]["Ward_Score"] = {}
	data["Score"]["Ward_Score"]["Active"] = false
	data["Score"]["Ward_Score"]["Min"] = {}
	data["Score"]["Ward_Score"]["Min"]["Active"] = false
	data["Score"]["Ward_Score"]["Min"]["Value"] = 0
	data["Score"]["Ward_Score"]["Max"] = {}
	data["Score"]["Ward_Score"]["Max"]["Active"] = false
	data["Score"]["Ward_Score"]["Max"]["Value"] = 0
	
	data["Misc"] = {}
	data["Misc"]["Gold"] = {}
	data["Misc"]["Gold"]["Active"] = false
	data["Misc"]["Gold"]["Min"] = {}
	data["Misc"]["Gold"]["Min"]["Active"] = false
	data["Misc"]["Gold"]["Min"]["Value"] = 0
	data["Misc"]["Gold"]["Max"] = {}
	data["Misc"]["Gold"]["Max"]["Active"] = false
	data["Misc"]["Gold"]["Max"]["Value"] = 0
	data["Misc"]["Level"] = {}
	data["Misc"]["Level"]["Active"] = false
	data["Misc"]["Level"]["Min"] = {}
	data["Misc"]["Level"]["Min"]["Active"] = false
	data["Misc"]["Level"]["Min"]["Value"] = 0
	data["Misc"]["Level"]["Max"] = {}
	data["Misc"]["Level"]["Max"]["Active"] = false
	data["Misc"]["Level"]["Max"]["Value"] = 0
	data["Misc"]["Respawn"] = {}
	data["Misc"]["Respawn"]["Active"] = false
	data["Misc"]["Respawn"]["Min"] = {}
	data["Misc"]["Respawn"]["Min"]["Active"] = false
	data["Misc"]["Respawn"]["Min"]["Value"] = 0
	data["Misc"]["Respawn"]["Max"] = {}
	data["Misc"]["Respawn"]["Max"]["Active"] = false
	data["Misc"]["Respawn"]["Max"]["Value"] = 0
	data["Misc"]["Is_Dead"] = {}
	data["Misc"]["Is_Dead"]["Active"] = false
	data["Misc"]["Is_Dead"]["Dead"] = {}
	data["Misc"]["Is_Dead"]["Dead"]["Active"] = false
	data["Misc"]["Is_Dead"]["Dead"]["Value"] = false
	data["Misc"]["Skin_ID"] = {}
	data["Misc"]["Skin_ID"]["Active"] = false
	data["Misc"]["Skin_ID"]["ID"] = {}
	data["Misc"]["Skin_ID"]["ID"]["Active"] = false
	data["Misc"]["Skin_ID"]["ID"]["Value"] = 0
	data["Misc"]["Summ_Name"] = {}
	data["Misc"]["Summ_Name"]["Active"] = false
	data["Misc"]["Summ_Name"]["Name"] = {}
	data["Misc"]["Summ_Name"]["Name"]["Active"] = false
	data["Misc"]["Summ_Name"]["Name"]["Value"] = ""
	data["Misc"]["Is_Bot"] = {}
	data["Misc"]["Is_Bot"]["Active"] = false
	data["Misc"]["Is_Bot"]["Bot"] = {}
	data["Misc"]["Is_Bot"]["Bot"]["Active"] = false
	data["Misc"]["Is_Bot"]["Bot"]["Value"] = false
	data["Misc"]["Map_Terrain"] = {}
	data["Misc"]["Map_Terrain"]["Active"] = false
	data["Misc"]["Map_Terrain"]["Terrain"] = {}
	data["Misc"]["Map_Terrain"]["Terrain"]["Active"] = false
	data["Misc"]["Map_Terrain"]["Terrain"]["Value"] = "Default"

	return data

func _on_Select_pressed() -> void:
	select_pressed.emit()

func _on_Delete_pressed() -> void:
	Messages.show_confirm(tr("CALL_EDITOR_CALL_CONFIRM_DELETE"), _CB_Messages_Confirm)

func _CB_Messages_Confirm(p_response: String) -> void:
	if p_response == "Ok":
		delete_requested.emit()
