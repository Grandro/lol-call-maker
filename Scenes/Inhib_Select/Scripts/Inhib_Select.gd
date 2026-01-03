extends Control
class_name InhibSelect

signal ok_pressed(p_selected: Array[String])

@onready var _a_SR: MarginContainer = get_node("HBox/SR")
@onready var _a_SR_Inhibs: Control = get_node("HBox/SR/Inhibs")
@onready var _a_HA: MarginContainer = get_node("HBox/HA")
@onready var _a_HA_Inhibs: Control = get_node("HBox/HA/Inhibs")
@onready var _a_NB: MarginContainer = get_node("HBox/NB")
@onready var _a_NB_Inhibs: Control = get_node("HBox/NB/Inhibs")
@onready var _a_Selected: VBoxContainer = get_node("HBox/Options/Selected/Scroll/VBox")
@onready var _a_OK: Button = get_node("HBox/Options/Selected/OK")

var _a_selected: Dictionary[String, Label] = {}
var _a_inhib_idxs: Dictionary = {}

func _ready() -> void:
	_a_OK.pressed.connect(_on_OK_pressed)
	
	for map_id: String in ["11", "12", "21"]:
		var container: Control
		match map_id:
			"11": container = _a_SR_Inhibs
			"12": container = _a_HA_Inhibs
			"21": container = _a_NB_Inhibs
		
		_a_inhib_idxs[map_id] = {}
		for child: InhibSelectInhibEntry in container.get_children():
			child.active_changed.connect(_on_Inhib_active_changed.bind(child))
			
			var ID: String = child.get_name()
			_a_inhib_idxs[map_id][ID] = child

func open(p_map_ID: String) -> void:
	_a_SR.hide()
	_a_HA.hide()
	_a_NB.hide()
	match p_map_ID:
		"11": _a_SR.show()
		"12": _a_HA.show()
		"21": _a_NB.show()
	
	show()

func update_selected(p_selected: Array[String], p_map_ID: String) -> void:
	for selected: String in p_selected:
		var instance: InhibSelectInhibEntry = _a_inhib_idxs[p_map_ID][selected]
		instance.set_active(true)

func _on_OK_pressed() -> void:
	var selected: Array[String] = _a_selected.keys()
	ok_pressed.emit(selected)
	
	hide()

func _on_Inhib_active_changed(p_active: bool, p_instance: InhibSelectInhibEntry) -> void:
	var ID: String = p_instance.get_name()
	if p_active:
		var instance: Label = Label.new()
		instance.set_h_size_flags(SIZE_SHRINK_CENTER)
		instance.set_text(ID)
		_a_selected[ID] = instance
		_a_Selected.add_child(instance)
	else:
		var instance: Label = _a_selected[ID]
		instance.queue_free()
		_a_selected.erase(ID)
