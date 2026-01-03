extends Control
class_name MainGame

signal summoner_data_updated(p_id: int, p_peer_id: int, p_data: Dictionary)

var _a_Summoner_Entry_Scene: PackedScene = preload("res://Scenes/Main/Game/Summoner_Entry/Summoner_Entry.tscn")
var _a_Call_Entry_Scene: PackedScene = preload("res://Scenes/Main/Game/Call_Entry.tscn")

@export var _e_request_time: float = 1.0

@onready var _a_Summoners: VBoxContainer = get_node("Margin/Summoners")
@onready var _a_Time: Label = get_node("Margin/VBox/Time")
@onready var _a_Call_Display_Name: Label = get_node("Margin/VBox/Call_Display/Name")
@onready var _a_Call_Display_Desc: Label = get_node("Margin/VBox/Call_Display/Desc")
@onready var _a_Locale: LocaleSelect = get_node("Margin/Locale")
@onready var _a_Calls: Node = get_node("Calls")
@onready var _a_Request: Timer = get_node("Request")

var _a_id: int = -1
var _a_summoner_entries: Dictionary[int, MainGameSummonerEntry] = {} # Match peer id to entry instance
var _a_champ_name: String = ""
var _a_summ_spell_1_id: String = ""
var _a_summ_spell_2_id: String = ""
var _a_map_id: int = -1
var _a_game_mode: String = ""
var _a_in_progress: bool = false

func _ready() -> void:
	_a_Request.timeout.connect(_on_Request_timeout)
	
	hide()

func open(p_id: int) -> void:
	_a_id = p_id
	_a_in_progress = true
	_request_ingame_data()
	_a_Request.start(_e_request_time)
	show()

func close() -> void:
	_a_id = 0
	_a_in_progress = false
	_clear_summoners()
	for child: MainGameCallEntry in _a_Calls.get_children():
		child.queue_free()
	_a_Request.stop()
	
	_a_Time.set_text("00:00:00")
	_a_Call_Display_Name.set_text(tr("NAME"))
	_a_Call_Display_Desc.set_text(tr("DESC"))
	
	hide()

func display_call(p_data: Dictionary, p_locale: String) -> void:
	_a_Locale.set_default_locale(p_locale)
	var selected_locale: String = _a_Locale.get_selected_locale()
	var tts_voices: PackedStringArray = DisplayServer.tts_get_voices_for_language(selected_locale)
	var tts_voice: String = ""
	if !tts_voices.is_empty():
		tts_voice = tts_voices[0]
	
	var call_name_args: Dictionary = p_data["Name"]
	var call_desc_args: Dictionary = p_data["Desc"]
	_a_Call_Display_Name.set_text(call_name_args[selected_locale])
	_a_Call_Display_Desc.set_text(call_desc_args[selected_locale])
	
	var instance: MainGameCallEntry = _a_Call_Entry_Scene.instantiate()
	instance.set_tts_voice(tts_voice)
	
	if p_data["Audio"]["Start"][selected_locale]["Active"]:
		var type: String = p_data["Audio"]["Start"][selected_locale]["Type"]
		instance.set_start_type(type)
		
		match type:
			"TTS":
				var text_args: Dictionary = p_data["Audio"]["Start"][selected_locale]["Data"]
				var text: String = text_args[selected_locale]
				instance.set_start_text(text)
			"File":
				var extension: String = p_data["Audio"]["Start"][selected_locale]["Extension"]
				var buffer: PackedByteArray = p_data["Audio"]["Start"][selected_locale]["Data"]
				var stream: AudioStream = null
				match extension:
					"ogg": stream = AudioStreamOggVorbis.load_from_buffer(buffer)
					"wav": stream = AudioStreamWAV.load_from_buffer(buffer)
				instance.set_start_audio_stream(stream)
	
	if !p_data["Audio"]["End"].is_empty():
		if p_data["Audio"]["End"][selected_locale]["Active"]:
			var type: String = p_data["Audio"]["End"][selected_locale]["Type"]
			var duration: float = p_data["Audio"]["End"]["Duration"]
			instance.set_end_type(type)
			instance.set_duration(duration)
			
			match type:
				"TTS":
					var text_args: Dictionary = p_data["Audio"]["End"][selected_locale]["Data"]
					var text: String = text_args[selected_locale]
					instance.set_end_text(text)
				"File":
					var extension: String = p_data["Audio"]["End"][selected_locale]["Extension"]
					var buffer: PackedByteArray = p_data["Audio"]["End"][selected_locale]["Data"]
					var stream: AudioStream = null
					match extension:
						"ogg": stream = AudioStreamOggVorbis.load_from_buffer(buffer)
						"wav": stream = AudioStreamWAV.load_from_buffer(buffer)
					instance.set_end_audio_stream(stream)
	
	_a_Calls.add_child(instance)

func update_summoner_data(p_id: int, p_data: Dictionary) -> void:
	var instance: MainGameSummonerEntry = _a_summoner_entries[p_id]
	instance.set_champ_id.call_deferred(p_data["Champ_ID"])
	instance.set_summ_spell_1_id.call_deferred(p_data["Summ_Spell_1_ID"])
	instance.set_summ_spell_2_id.call_deferred(p_data["Summ_Spell_2_ID"])

func instantiate_summoner(p_id: int, p_instance: MainPeersPeerEntry) -> void:
	var s_game_name: String = p_instance.get_s_game_name()
	var s_tag_line: String = p_instance.get_s_tag_line()
	var instance: MainGameSummonerEntry = _a_Summoner_Entry_Scene.instantiate()
	instance.set_name(s_game_name + "#" + s_tag_line)
	instance.set_id(p_id)
	instance.set_name_.call_deferred(s_game_name + "#" + s_tag_line)
	
	_a_summoner_entries[p_id] = instance
	_a_Summoners.add_child(instance)

func delete_summoner(p_id: int) -> void:
	var instance: MainGameSummonerEntry = _a_summoner_entries[p_id]
	_a_summoner_entries.erase(p_id)
	instance.queue_free()

func _clear_summoners() -> void:
	_a_summoner_entries.clear()
	for child: MainGameSummonerEntry in _a_Summoners.get_children():
		child.queue_free()

func _request_ingame_data() -> void:
	HTTP_Handler.request("Ingame_All", _CB_HTTP_Handler_Ingame_All)

func _add_all_player_data(p_data: Dictionary, p_args: Dictionary) -> void:
	var items: Array[String] = []
	for item_args: Dictionary in p_args["items"]:
		items.push_back(str(int(item_args["itemID"])))
	_a_champ_name = _get_champ_name(p_args["rawChampionName"], _a_champ_name)
	p_data["Champ_ID"] = Cache_Handler.get_champ_key_from_id(_a_champ_name)
	p_data["Is_Dead"] = p_args["isDead"]
	p_data["Items"] = items
	p_data["Lane"] = _get_ingame_data_lane(p_args["position"])
	p_data["Respawn"] = p_args["respawnTimer"]
	p_data["Score"] = _get_ingame_data_score(p_args["scores"])
	p_data["Skin_ID"] = p_args["skinID"]
	p_data["Summ_Name"] = p_args["riotId"]
	var summ_spell_1_raw_display_name: String = p_args["summonerSpells"]["summonerSpellOne"]["rawDisplayName"]
	var summ_spell_2_raw_display_name: String = p_args["summonerSpells"]["summonerSpellTwo"]["rawDisplayName"]
	_a_summ_spell_1_id = _get_summ_spell_id(summ_spell_1_raw_display_name, _a_summ_spell_1_id)
	_a_summ_spell_2_id = _get_summ_spell_id(summ_spell_2_raw_display_name, _a_summ_spell_2_id)
	p_data["Summ_Spell_1_ID"] = _a_summ_spell_1_id
	p_data["Summ_Spell_2_ID"] = _a_summ_spell_2_id
	p_data["Team"] = p_args["team"]

func _get_champ_name(p_champ_raw_name: String, p_curr_value: String) -> String:
	if !p_curr_value.is_empty() && p_curr_value in p_champ_raw_name:
		return p_curr_value
	
	var champ_data_keys: Dictionary[String, String] = Cache_Handler.get_champ_data_keys()
	for champ_name: String in champ_data_keys:
		if champ_name in p_champ_raw_name:
			return champ_name
	
	# Should not happen
	push_warning("Trouble finding champ_name for: ", p_champ_raw_name)
	return p_champ_raw_name.split("_")[3]

func _get_summ_spell_id(p_summ_spell_raw_display_name: String, p_curr_value: String) -> String:
	if !p_curr_value.is_empty() && p_curr_value in p_summ_spell_raw_display_name:
		return p_curr_value
	
	var summ_spell_data_keys: Dictionary[String, String] = Cache_Handler.get_summ_spell_data_keys()
	for summ_spell_id: String in summ_spell_data_keys.values():
		if summ_spell_id in p_summ_spell_raw_display_name:
			return summ_spell_id
	
	# Should not happen
	push_warning("Trouble finding summ_spell_id for: ", p_summ_spell_raw_display_name)
	return p_summ_spell_raw_display_name.split("_")[2]

func _get_self_ingame_data(p_ingame_data: Dictionary, p_self_data_idx: int) -> Dictionary:
	var data: Dictionary = {}
	data["Ability"] = _get_self_ingame_data_ability(p_ingame_data["activePlayer"]["abilities"])
	data["Stats"] = _get_self_ingame_data_stats(p_ingame_data["activePlayer"]["championStats"])
	data["Gold"] = p_ingame_data["activePlayer"]["currentGold"]
	data["Runes"] = _get_self_ingame_data_runes(p_ingame_data["activePlayer"]["fullRunes"])
	data["Level"] = p_ingame_data["activePlayer"]["level"]
	
	var self_data: Dictionary = p_ingame_data["allPlayers"][p_self_data_idx]
	_add_all_player_data(data, self_data)
	
	return data

func _get_self_data_idx(p_all_args: Array[Dictionary], p_active_player_args: Dictionary) -> int:
	for i: int in p_all_args.size():
		var args: Dictionary = p_all_args[i]
		if args["riotIdGameName"] != p_active_player_args["riotIdGameName"]:
			continue
		if args["riotIdTagLine"] != p_active_player_args["riotIdTagLine"]:
			continue
		return i
	
	return -1

func _get_self_ingame_data_ability(p_args: Dictionary) -> Dictionary:
	var data: Dictionary = {}
	for ability: String in ["Q", "W", "E", "R"]:
		data[ability] = {}
		data[ability]["Level"] = p_args[ability]["abilityLevel"]
		data[ability]["ID"] = p_args[ability]["id"]
	
	return data

func _get_self_ingame_data_stats(p_args: Dictionary) -> Dictionary:
	var data: Dictionary = {}
	data["Ability_Haste"] = p_args["abilityHaste"]
	data["Ability_Power"] = p_args["abilityPower"]
	data["Armor"] = p_args["armor"]
	data["Armor_Penetration_Flat"] = p_args["armorPenetrationFlat"]
	data["Armor_Penetration_Percent"] = p_args["armorPenetrationPercent"]
	data["Attack_Damage"] = p_args["attackDamage"]
	data["Attack_Range"] = p_args["attackRange"]
	data["Attack_Speed"] = p_args["attackSpeed"]
	data["Bonus_Armor_Penetration_Percent"] = p_args["bonusArmorPenetrationPercent"]
	data["Bonus_Magic_Penetration_Percent"] = p_args["bonusMagicPenetrationPercent"]
	data["Crit_Chance"] = p_args["critChance"]
	data["Crit_Damage"] = p_args["critDamage"]
	data["Current_Health"] = p_args["currentHealth"]
	data["Heal_Shield_Power"] = p_args["healShieldPower"]
	data["Health_Regen_Rate"] = p_args["healthRegenRate"]
	data["Life_Steal"] = p_args["lifeSteal"]
	data["Magic_Lethality"] = p_args["magicLethality"]
	data["Magic_Penetration_Flat"] = p_args["magicPenetrationFlat"]
	data["Magic_Penetration_Percent"] = p_args["magicPenetrationPercent"]
	data["Magic_Resist"] = p_args["magicResist"]
	data["Max_Health"] = p_args["maxHealth"]
	data["Move_Speed"] = p_args["moveSpeed"]
	data["Omnivamp"] = p_args["omnivamp"]
	data["Physical_Lethality"] = p_args["physicalLethality"]
	data["Physical_Vamp"] = p_args["physicalVamp"]
	data["Resource_Max"] = p_args["resourceMax"]
	data["Resource_Regen_Rate"] = p_args["resourceRegenRate"]
	data["Resource_Type"] = p_args["resourceType"]
	data["Resource_Value"] = p_args["resourceValue"]
	data["Spell_Vamp"] = p_args["spellVamp"]
	data["Tenacity"] = p_args["tenacity"]
	
	return data

func _get_self_ingame_data_runes(p_args: Dictionary) -> Dictionary:
	var data: Dictionary = {}
	data["Left"] = {}
	data["Left"]["0"] = p_args["generalRunes"][0]["id"]
	data["Left"]["1"] = p_args["generalRunes"][1]["id"]
	data["Left"]["2"] = p_args["generalRunes"][2]["id"]
	data["Left"]["3"] = p_args["generalRunes"][3]["id"]
	data["Left"]["Tree"] = p_args["primaryRuneTree"]["id"]
	data["Right"] = {}
	data["Right"]["0"] = p_args["generalRunes"][4]["id"]
	data["Right"]["1"] = p_args["generalRunes"][5]["id"]
	data["Right"]["Tree"] = p_args["secondaryRuneTree"]["id"]
	data["Stats"] = {}
	data["Stats"]["0"] = p_args["statRunes"][0]["id"]
	data["Stats"]["1"] = p_args["statRunes"][1]["id"]
	data["Stats"]["2"] = p_args["statRunes"][2]["id"]
	
	return data

func _get_ingame_data_lane(p_position: String) -> String:
	match p_position:
		"": return ""
		"NONE": return "Lane"
		_: return p_position.capitalize()

func _get_ingame_data_score(p_args: Dictionary) -> Dictionary:
	var data = {}
	data["Assists"] = p_args["assists"]
	data["Creep_Score"] = p_args["creepScore"]
	data["Deaths"] = p_args["deaths"]
	data["Kills"] = p_args["kills"]
	data["Ward_Score"] = p_args["wardScore"]
	
	return data

func get_id() -> int:
	return _a_id

func get_map_id() -> int:
	return _a_map_id

func get_game_mode() -> String:
	return _a_game_mode

func set_in_progress(p_in_progress: bool) -> void:
	_a_in_progress = p_in_progress

func get_in_progress() -> bool:
	return _a_in_progress

func set_locales(p_locales: Array[String]) -> void:
	_a_Locale.update_options(p_locales)

func _on_Request_timeout() -> void:
	_request_ingame_data()

func _CB_HTTP_Handler_Ingame_All(p_response: Variant) -> void:
	if p_response == null:
		return
	if p_response["activePlayer"].has("error"):
		return
	
	var all_players_args: Array[Dictionary]; all_players_args.assign(p_response["allPlayers"])
	var active_player_args: Dictionary = p_response["activePlayer"]
	var self_data_idx = _get_self_data_idx(all_players_args, active_player_args)
	print("Self Data Idx: ", self_data_idx)
	if self_data_idx == -1:
		return
	
	var data: Dictionary = {}
	data["Self"] = _get_self_ingame_data(p_response, self_data_idx)
	data["All"] = []
	for i: int in all_players_args.size():
		var args: Dictionary = all_players_args[i]
		var player_data: Dictionary = {}
		_add_all_player_data(player_data, args)
		data["All"].push_back(player_data)
	data["Self_Idx"] = self_data_idx
	
	data["Events"] = p_response["events"]["Events"]
	
	var game_seconds: float = p_response["gameData"]["gameTime"]
	data["Game_Data"] = {}
	data["Game_Data"]["Time"] = game_seconds
	data["Game_Data"]["Map_Terrain"] = p_response["gameData"]["mapTerrain"]
	_a_map_id = int(p_response["gameData"]["mapNumber"])
	_a_game_mode = p_response["gameData"]["gameMode"]
	# ------------------------------
	
	var time: Array[int] = Global.seconds_to_time_hours(round(game_seconds))
	var hours: String = str(time[0]).pad_zeros(2)
	var minutes: String = str(time[1]).pad_zeros(2)
	var seconds: String = str(time[2]).pad_zeros(2)
	var text: String = "%s:%s:%s" % [hours, minutes, seconds]
	_a_Time.set_text(text)
	
	var peer_id: int = multiplayer.get_unique_id()
	summoner_data_updated.emit(_a_id, peer_id, data)
