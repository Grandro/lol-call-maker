extends VBoxContainer
class_name MainGameSummonerEntry

@onready var _a_Name: Label = get_node("Name/Value")
@onready var _a_Champ: TextureRect = get_node("VBox/Champ")
@onready var _a_Summ_Spell_1: TextureRect = get_node("VBox/HBox/Summ_Spell_1")
@onready var _a_Summ_Spell_2: TextureRect = get_node("VBox/HBox/Summ_Spell_2")

var _a_id: int

func set_id(p_id: int) -> void:
	_a_id = p_id

func get_id() -> int:
	return _a_id

func set_name_(p_name: String) -> void:
	_a_Name.set_text(p_name)

func set_champ_id(p_champ_id: String) -> void:
	Cache_Handler.get_champ_icon(p_champ_id, _CB_Cache_Handler_Champ_Icon)

func set_summ_spell_1_id(p_summ_spell_id: String) -> void:
	Cache_Handler.get_summ_spell_icon(p_summ_spell_id, _CB_Cache_Handler_Summ_Spell_Icon.bind(_a_Summ_Spell_1))

func set_summ_spell_2_id(p_summ_spell_id: String) -> void:
	Cache_Handler.get_summ_spell_icon(p_summ_spell_id, _CB_Cache_Handler_Summ_Spell_Icon.bind(_a_Summ_Spell_2))

func _CB_Cache_Handler_Champ_Icon(p_texture: Texture) -> void:
	_a_Champ.set_texture(p_texture)

func _CB_Cache_Handler_Summ_Spell_Icon(p_texture: Texture, p_instance: TextureRect) -> void:
	p_instance.set_texture(p_texture)
