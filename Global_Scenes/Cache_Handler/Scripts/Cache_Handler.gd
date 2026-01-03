extends Node

var _a_Request_Scene: PackedScene = preload("res://Global_Scenes/Cache_Handler/Request.tscn")
var _a_Item_None: Texture = preload("res://Scenes/Call_Editor/Call_Edit/Menus/Items/Sprites/-1.png")
var _a_Summ_Spell_None: Texture = preload("res://Scenes/Call_Editor/Call_Edit/Menus/Summ_Spells/Sprites/SummonerNone.png")

@onready var _a_Requests: Node = get_node("Requests")

var _a_champ_data: Dictionary = {}
var _a_summ_spell_data: Dictionary = {}
var _a_item_data: Dictionary = {}
var _a_rune_data: Dictionary = {}

var _a_first_league_locale: String
var _a_champ_data_keys: Dictionary[String, String] = {}
var _a_summ_spell_data_keys: Dictionary[String, String] = {}

var _a_champ_icons: Dictionary[String, Texture] = {}
var _a_summ_spell_icons: Dictionary[String, Texture] = {}
var _a_item_icons: Dictionary[String, Texture] = {}
var _a_rune_icons: Dictionary[String, Texture] = {}
var _a_statmod_icons: Dictionary[String, Texture] = {}
var _a_pos_icons: Dictionary[String, Texture] = {}
var _a_map_backgrounds: Dictionary[String, Texture] = {}

var _a_requests: Dictionary[String, CacheHandlerRequest] = {} # Match key to instance

func _ready() -> void:
	Global.prep_finished.connect(_on_Global_prep_finished)
	
	_a_summ_spell_data_keys["-1"] = "SummonerNone"
	_a_summ_spell_icons["SummonerNone"] = _a_Summ_Spell_None
	_a_item_icons["-1"] = _a_Item_None

func request(p_request: String, p_url_arg: String, p_file_name: String, p_cb: Callable) -> void:
	var key: String = p_request + p_url_arg
	if !_a_requests.has(key):
		var instance: CacheHandlerRequest = _a_Request_Scene.instantiate()
		instance.completed.connect(_on_Request_completed.bind(key))
		instance.set_name(key)
		instance.process.call_deferred(p_request, p_url_arg, p_file_name)

		_a_requests[key] = instance
		_a_Requests.add_child(instance)
	_a_requests[key].add_cb(p_cb)

func _store_champ_data_keys(p_data: Dictionary) -> void:
	for champ: String in p_data["data"]:
		var key: String = p_data["data"][champ]["key"]
		_a_champ_data_keys[champ] = key

func _store_summ_spell_data_keys(p_data: Dictionary) -> void:
	for summ_spell: String in p_data["data"]:
		var key: String = p_data["data"][summ_spell]["id"]
		_a_summ_spell_data_keys[key] = summ_spell

func get_champ_icon(p_key: String, p_cb: Callable) -> void:
	if _a_champ_icons.has(p_key):
		p_cb.call(_a_champ_icons[p_key])
		return
	
	var file_name: String = "%s.png" % p_key
	request("Champ_Icon", p_key, file_name, _CB_Cache_Handler_Champ_Icon.bind(p_key, p_cb))

func get_summ_spell_icon(p_key: String, p_cb: Callable) -> void:
	var data_key: String = _a_summ_spell_data_keys[p_key]
	if _a_summ_spell_icons.has(data_key):
		p_cb.call(_a_summ_spell_icons[data_key])
		return
	
	var file_name: String = "%s.png" % data_key
	request("Summ_Spell_Icon", data_key, file_name, _CB_Cache_Handler_Summ_Spell_Icon.bind(data_key, p_cb))

func get_item_icon(p_key: String, p_cb: Callable) -> void:
	if _a_item_icons.has(p_key):
		p_cb.call(_a_item_icons[p_key])
		return
	
	var file_name: String = "%s.png" % p_key
	request("Item_Icon", p_key, file_name, _CB_Cache_Handler_Item_Icon.bind(p_key, p_cb))

func get_rune_icon(p_key: String, p_cb: Callable) -> void:
	if _a_rune_icons.has(p_key):
		p_cb.call(_a_rune_icons[p_key])
		return
	
	var file_name: String = p_key.get_file()
	request("Perk_Runes_Icon", p_key, file_name, _CB_Cache_Handler_Perk_Runes_Icon.bind(p_key, p_cb))

func get_statmod_icon(p_key: String, p_cb: Callable) -> void:
	if _a_statmod_icons.has(p_key):
		p_cb.call(_a_statmod_icons[p_key])
		return
	
	var file_name: String = "%s.png" % p_key
	request("Perk_Statmods_Icon", p_key, file_name, _CB_Cache_Handler_Perk_Statmods_Icon.bind(p_key, p_cb))

func get_pos_icon(p_key: String, p_cb: Callable) -> void:
	if _a_pos_icons.has(p_key):
		p_cb.call(_a_pos_icons[p_key])
		return
	
	var file_name: String = "%s.png" % p_key
	request("Pos_Icon", p_key, file_name, _CB_Cache_Handler_Pos_Icon.bind(p_key, p_cb))

func get_map_background(p_key: String, p_cb: Callable) -> void:
	if _a_map_backgrounds.has(p_key):
		p_cb.call(_a_map_backgrounds[p_key])
		return
	
	var file_name: String = "%s.png" % p_key
	request("Map_Background", p_key, file_name, _CB_Cache_Handler_Map_Background.bind(p_key, p_cb))

func get_champ_data(p_locale: String) -> Dictionary:
	return _a_champ_data[p_locale]

func get_summ_spell_data(p_locale: String) -> Dictionary:
	return _a_summ_spell_data[p_locale]

func get_rune_data(p_locale: String) -> Dictionary:
	return _a_rune_data[p_locale]

func get_item_data(p_locale: String) -> Dictionary:
	return _a_item_data[p_locale]

func get_champ_data_keys() -> Dictionary[String, String]:
	return _a_champ_data_keys

func get_summ_spell_data_keys() -> Dictionary[String, String]:
	return _a_summ_spell_data_keys

func get_champ_key_from_id(p_champ_id: String) -> String:
	return _a_champ_data_keys[p_champ_id]

func _on_Global_prep_finished():
	var league_locales: Array[String] = Global.get_league_locales()
	_a_first_league_locale = league_locales[0]
	for locale: String in league_locales:
		var file_name: String = "%s.json" % locale
		request("Champ_Data", locale, file_name, _CB_Cache_Handler_Champ_Data.bind(locale))
		request("Summ_Spell_Data", locale, file_name, _CB_Cache_Handler_Summ_Spell_Data.bind(locale))
		request("Item_Data", locale, file_name, _CB_Cache_Handler_Item_Data.bind(locale))
		request("Runes_Data", locale, file_name, _CB_Cache_Handler_Runes_Data.bind(locale))

func _on_Request_completed(p_response: Variant, p_cbs: Array[Callable], p_key: String) -> void:
	_a_requests.erase(p_key)
	for cb: Callable in p_cbs:
		if cb.is_valid():
			cb.call(p_response)

func _CB_Cache_Handler_Champ_Data(p_response, p_locale: String) -> void:
	_a_champ_data[p_locale] = p_response
	if p_locale == _a_first_league_locale:
		_store_champ_data_keys(p_response)

func _CB_Cache_Handler_Summ_Spell_Data(p_response, p_locale: String) -> void:
	_a_summ_spell_data[p_locale] = p_response
	if p_locale == _a_first_league_locale:
		_store_summ_spell_data_keys(p_response)

func _CB_Cache_Handler_Item_Data(p_response, p_locale: String) -> void:
	_a_item_data[p_locale] = p_response

func _CB_Cache_Handler_Runes_Data(p_response, p_locale: String) -> void:
	var data: Dictionary = {}
	for args: Dictionary in p_response:
		var id: int = int(args["id"])
		args.erase("id")
		data[id] = args
	_a_rune_data[p_locale] = data

func _CB_Cache_Handler_Champ_Icon(p_texture: Texture, p_key: String, p_cb: Callable) -> void:
	_a_champ_icons[p_key] = p_texture
	if p_cb.is_valid():
		p_cb.call(p_texture)

func _CB_Cache_Handler_Summ_Spell_Icon(p_texture: Texture, p_key: String, p_cb: Callable) -> void:
	_a_summ_spell_icons[p_key] = p_texture
	if p_cb.is_valid():
		p_cb.call(p_texture)

func _CB_Cache_Handler_Item_Icon(p_texture: Texture, p_key: String, p_cb: Callable) -> void:
	_a_item_icons[p_key] = p_texture
	if p_cb.is_valid():
		p_cb.call(p_texture)

func _CB_Cache_Handler_Perk_Runes_Icon(p_texture: Texture, p_key: String, p_cb: Callable) -> void:
	_a_rune_icons[p_key] = p_texture
	if p_cb.is_valid():
		p_cb.call(p_texture)

func _CB_Cache_Handler_Perk_Statmods_Icon(p_texture: Texture, p_key: String, p_cb: Callable) -> void:
	_a_statmod_icons[p_key] = p_texture
	if p_cb.is_valid():
		p_cb.call(p_texture)

func _CB_Cache_Handler_Pos_Icon(p_texture: Texture, p_key: String, p_cb: Callable) -> void:
	_a_pos_icons[p_key] = p_texture
	if p_cb.is_valid():
		p_cb.call(p_texture)

func _CB_Cache_Handler_Map_Background(p_texture: Texture, p_key: String, p_cb: Callable) -> void:
	_a_map_backgrounds[p_key] = p_texture
	if p_cb.is_valid():
		p_cb.call(p_texture)
