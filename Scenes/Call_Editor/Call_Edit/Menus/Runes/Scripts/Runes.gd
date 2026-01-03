extends CallEditorCallEditMenuBase
class_name CallEditorCallMenuRunes

const _a_RUNES_ORDER: Array[int] = [8000, 8100, 8200, 8400, 8300]
const _a_PROGRESS: Array[int] = [70, 167, 264, 361]

@onready var _a_Left_Selected: TextureRect = get_node("VBox/Table/Left/Progress/VBox/Selected")
@onready var _a_Left_Dots: VBoxContainer = get_node("VBox/Table/Left/Progress/VBox/Dots")
@onready var _a_Left_Line: ColorRect = get_node("VBox/Table/Left/Progress/Line/FG")
@onready var _a_Left: VBoxContainer = get_node("VBox/Table/Left/VBox")
@onready var _a_Left_0: HBoxContainer = get_node("VBox/Table/Left/VBox/0")
@onready var _a_Right_Selected: TextureRect = get_node("VBox/Table/Right/Progress/Up/VBox/Selected")
@onready var _a_Right_Dots: VBoxContainer = get_node("VBox/Table/Right/Progress/Up/VBox/Dots")
@onready var _a_Right_Line: ColorRect = get_node("VBox/Table/Right/Progress/Up/Line/FG")
@onready var _a_Right: VBoxContainer = get_node("VBox/Table/Right/VBox/Up")
@onready var _a_Right_0: HBoxContainer = get_node("VBox/Table/Right/VBox/Up/0")
@onready var _a_Stats: VBoxContainer = get_node("VBox/Table/Right/VBox/Down")
@onready var _a_Stats_Dots: VBoxContainer = get_node("VBox/Table/Right/Progress/Down/Dots")

var _a_rune_data: Dictionary # Rune data from HTTP request
var _a_data: Dictionary = {} # Own data to save to file
var _a_right_tree: Dictionary = {} # Instances of right tree
var _a_selected_left_runes: Array[CallEditorCallMenuRunesRuneEntry] = [null, null, null, null]
var _a_selected_right_runes: Array[CallEditorCallMenuRunesRuneEntry] = [null, null]
var _a_selected_stats: Array[CallEditorCallMenuRunesStatEntry] = [null, null, null]

func _ready() -> void:
	var locale: String = TranslationServer.get_locale()
	_a_rune_data = Cache_Handler.get_rune_data(locale)
	
	_a_data["Left"] = {}
	_a_data["Right"] = {}
	_a_data["Stats"] = {}
	
	_a_data["Left"]["Tree"] = -1
	for i: int in 4:
		_a_data["Left"][str(i)] = -1
	
	_a_data["Right"]["Tree"] = -1
	for i: int in 2:
		_a_data["Right"][str(i)] = -1
	
	for i: int in _a_RUNES_ORDER.size():
		var id: int = _a_RUNES_ORDER[i]
		var sub_path: String = _a_rune_data[id]["icon"]
		
		var l_child: TextureButton = _a_Left_0.get_child(i)
		l_child.pressed.connect(_on_Rune_Tree_pressed.bind("Left", id))
		Cache_Handler.get_rune_icon(sub_path, _CB_Cache_Handler_Rune_Icon.bind(l_child, true, id, "Left"))
		
		var r_child: TextureButton = _a_Right_0.get_child(i)
		r_child.pressed.connect(_on_Rune_Tree_pressed.bind("Right", id))
		_a_right_tree[id] = r_child
		Cache_Handler.get_rune_icon(sub_path, _CB_Cache_Handler_Rune_Icon.bind(r_child, true, id, "Right"))
	
	for i: int in range(1, _a_Left.get_child_count()):
		var hbox: HBoxContainer = _a_Left.get_child(i)
		for child: CallEditorCallMenuRunesRuneEntry in hbox.get_children():
			child.pressed.connect(_on_Rune_pressed.bind("Left", child))
			child.set_y(i - 1)
			child.hide()
	
	for i: int in range(1, _a_Right.get_child_count()):
		var hbox: HBoxContainer = _a_Right.get_child(i)
		for child: CallEditorCallMenuRunesRuneEntry in hbox.get_children():
			child.pressed.connect(_on_Rune_pressed.bind("Right", child))
			child.set_y(i - 1)
			child.hide()
	
	for i: int in 3:
		_a_data["Stats"][str(i)] = -1
	
	for i: int in _a_Stats.get_child_count():
		var hbox: HBoxContainer = _a_Stats.get_child(i)
		for j: int in hbox.get_child_count():
			var child: CallEditorCallMenuRunesStatEntry = hbox.get_child(j)
			var stat_name: String = child.get_stat_name()
			child.pressed.connect(_on_Stat_pressed.bind(child))
			child.set_y(i)
			Cache_Handler.get_statmod_icon(stat_name, _CB_Cache_Handler_Statmod_Icon.bind(child))

func open(p_entry_data: Dictionary, p_call_set: Dictionary) -> void:
	var data = p_entry_data["Runes"]
	
	_a_data["Left"] = data["Left"]
	var tree_id: int = int(data["Left"]["Tree"])
	if tree_id != -1:
		var sub_path: String = _a_rune_data[tree_id]["icon"]
		Cache_Handler.get_rune_icon(sub_path, _CB_Cache_Handler_Rune_Icon.bind(_a_Left_Selected, false, tree_id, "Left"))
		_update_runes("Left", tree_id, data["Left"])
		_a_right_tree[tree_id].hide()
	else:
		_reset_runes("Left", true)
	
	_a_data["Right"] = data["Right"]
	tree_id = int(data["Right"]["Tree"])
	if tree_id != -1:
		var sub_path: String = _a_rune_data[tree_id]["icon"]
		Cache_Handler.get_rune_icon(sub_path, _CB_Cache_Handler_Rune_Icon.bind(_a_Right_Selected, false, tree_id, "Right"))
		_update_runes("Right", tree_id, data["Right"])
	else:
		_reset_runes("Right", true)
	
	_a_data["Stats"] = data["Stats"]
	for i: int in _a_Stats.get_child_count():
		var hbox: HBoxContainer = _a_Stats.get_child(i)
		var dot: CallEditorCallMenuRunesDotEntry = _a_Stats_Dots.get_child(i)
		var has_id: bool = false
		for child: CallEditorCallMenuRunesStatEntry in hbox.get_children():
			var stat: int = child.get_stat_ID()
			if data["Stats"][str(i)] == stat:
				child.set_active(true)
				_a_selected_stats[i] = child
				dot.set_pressed(true)
				has_id = true
			else:
				child.set_active(false)
		
		if !has_id:
			dot.set_pressed(false)
	
	super(p_entry_data, p_call_set)

func close() -> void:
	var data: Dictionary = _a_entry_data["Runes"]
	data["Left"] = _a_data["Left"]
	data["Right"] = _a_data["Right"]
	data["Stats"] = _a_data["Stats"]
	
	super()

func _update_runes(p_side: String, p_id: int, p_data: Dictionary = {}) -> void:
	var slots: Array[Dictionary]; slots.assign(_a_rune_data[p_id]["slots"])
	var container: VBoxContainer
	var idx: int
	match p_side:
		"Left":
			idx = 0
			container = _a_Left
		"Right":
			idx = 1
			container = _a_Right
	
	for i: int in range(idx, slots.size()):
		var runes: Array[Dictionary]; runes.assign(slots[i]["runes"])
		var runes_amount: int = runes.size()
		var hbox: HBoxContainer
		match p_side:
			"Left": 
				hbox = container.get_child(i + 1)
				if i == 0:
					match runes_amount:
						3: hbox.set("theme_override_constants/separation", 20)
						4: hbox.set("theme_override_constants/separation", 0)
			"Right": 
				hbox = container.get_child(i)
		
		for j: int in hbox.get_child_count():
			var child: CallEditorCallMenuRunesRuneEntry = hbox.get_child(j)
			if j < runes_amount:
				var args: Dictionary = runes[j]
				var sub_path: String = args["icon"]
				var id: int = args["id"]
				child.set_id(id)
				var tree_id: int = _a_data[p_side]["Tree"]
				Cache_Handler.get_rune_icon(sub_path, _CB_Cache_Handler_Rune_Icon.bind(child, true, tree_id, p_side))
				
				if !p_data.is_empty():
					match p_side:
						"Left":
							if p_data[str(i)] == id:
								child.set_active(true)
								_a_selected_left_runes[i] = child
								_set_dot_pressed("Left", true, i)
							else:
								child.set_active(false)
						"Right":
							var has_id: bool = false
							for k: int in 2:
								if p_data[str(k)] == id:
									child.set_active(true)
									_a_selected_right_runes[k] = child
									_set_dot_pressed("Right", true, k)
									has_id = true
							
							if !has_id:
								child.set_active(false)
				
				child.show()
			else:
				child.hide()

func _update_right_tree(p_id: int) -> void:
	var instance: TextureButton = _a_right_tree[p_id]
	for child: TextureButton in _a_Right_0.get_children():
		if child == instance:
			child.hide()
		else:
			child.show()
	
	var r_selected: int = _a_data["Right"]["Tree"]
	if p_id == r_selected || r_selected == -1:
		_reset_runes("Right", true)
		_a_Right_Selected.set_texture(null)
		_a_data["Right"]["Tree"] = -1
		_a_selected_right_runes = [null, null]

func _reset_runes(p_side: String, p_hide: bool) -> void:
	var container: VBoxContainer
	var dots: VBoxContainer
	match p_side:
		"Left":
			container = _a_Left
			dots = _a_Left_Dots
			_a_selected_left_runes = [null, null, null, null]
		"Right":
			container = _a_Right
			dots = _a_Right_Dots
			_a_selected_right_runes = [null, null]
	
	for i: int in range(1, container.get_child_count()):
		var hbox: HBoxContainer = container.get_child(i)
		match p_side:
			"Left":
				var dot: CallEditorCallMenuRunesDotEntry = dots.get_child(i - 1)
				_a_data["Left"][str(i - 1)] = -1
				if dot.is_pressed():
					dot.set_pressed(false)
			"Right":
				if i < 3:
					var dot: CallEditorCallMenuRunesDotEntry = dots.get_child(i - 1)
					_a_data["Right"][str(i - 1)] = -1
					if dot.is_pressed():
						dot.set_pressed(false)
		
		for child: CallEditorCallMenuRunesRuneEntry in hbox.get_children():
			child.set_active(false)
			if p_hide:
				child.set_texture_normal(null)
	
	_update_progress(p_side)

func _set_dot_pressed(p_side: String, p_pressed: bool, p_y: int) -> void:
	var child: CallEditorCallMenuRunesDotEntry
	match p_side:
		"Left": child = _a_Left_Dots.get_child(p_y)
		"Right": child = _a_Right_Dots.get_child(p_y)
	
	child.set_pressed(p_pressed)
	_update_progress(p_side)

func _update_progress(p_side: String) -> void:
	var count: int
	match p_side:
		"Left": count = 3
		"Right": count = 1
	
	var progress: int = 0
	for i: int in count:
		var id: int = _a_data[p_side][str(i)]
		if id == -1:
			break
		else:
			progress += 1
	
	var y: int = _a_PROGRESS[progress]
	match p_side:
		"Left": _a_Left_Line.set_custom_minimum_size(Vector2(6, y))
		"Right": _a_Right_Line.set_custom_minimum_size(Vector2(6, y))

func _on_Rune_Tree_pressed(p_side: String, p_id: int) -> void:
	var selected: int = _a_data[p_side]["Tree"]
	if p_id == selected:
		_a_data[p_side]["Tree"] = -1
		_reset_runes(p_side, true)
		match p_side:
			"Left": _a_Left_Selected.set_texture(null)
			"Right": _a_Right_Selected.set_texture(null)
		return
	
	_a_data[p_side]["Tree"] = p_id
	
	var sub_path: String = _a_rune_data[p_id]["icon"]
	match p_side:
		"Left":
			Cache_Handler.get_rune_icon(sub_path, _CB_Cache_Handler_Rune_Icon.bind(_a_Left_Selected, false, p_id, "Left"))
			_update_right_tree(p_id)
		"Right":
			Cache_Handler.get_rune_icon(sub_path, _CB_Cache_Handler_Rune_Icon.bind(_a_Right_Selected, false, p_id, "Right"))
	
	_update_runes(p_side, p_id)
	if selected != -1:
		_reset_runes(p_side, false)

func _on_Rune_pressed(p_side: String, p_instance: CallEditorCallMenuRunesRuneEntry) -> void:
	var y: int = p_instance.get_y()
	var id: int = p_instance.get_id()
	match p_side:
		"Left":
			var instance: CallEditorCallMenuRunesRuneEntry = _a_selected_left_runes[y]
			if instance == p_instance:
				p_instance.set_active(false)
				_a_data["Left"][str(y)] = -1
				_a_selected_left_runes[y] = null
				_set_dot_pressed("Left", false, y)
			else:
				p_instance.set_active(true)
				if instance != null:
					instance.set_active(false)
				_a_data["Left"][str(y)] = id
				_a_selected_left_runes[y] = p_instance
				_set_dot_pressed("Left", true, y)
		
		"Right":
			var idx: int = _a_selected_right_runes.find(p_instance)
			if idx != -1:
				p_instance.set_active(false)
				_a_data["Right"][str(idx)] = -1
				_a_selected_right_runes[idx] = null
				_set_dot_pressed("Right", false, idx)
				return
			
			for i: int in _a_selected_right_runes.size():
				var instance: CallEditorCallMenuRunesRuneEntry = _a_selected_right_runes[i]
				if instance == null:
					p_instance.set_active(true)
					_a_data["Right"][str(i)] = id
					_a_selected_right_runes[i] = p_instance
					_set_dot_pressed("Right", true, i)
					return
				
				if instance.get_y() == y:
					instance.set_active(false)
					p_instance.set_active(true)
					_a_data["Right"][str(i)] = id
					_a_selected_right_runes[i] = p_instance
					_set_dot_pressed("Right", true, i)
					return
			
			var instance: CallEditorCallMenuRunesRuneEntry = _a_selected_right_runes[1]
			instance.set_active(false)
			p_instance.set_active(true)
			_a_data["Right"]["1"] = id
			_a_selected_right_runes[1] = p_instance
			_set_dot_pressed("Right", true, 1)

func _on_Stat_pressed(p_instance: CallEditorCallMenuRunesStatEntry) -> void:
	var y: int = p_instance.get_y()
	var stat: int = p_instance.get_stat_ID()
	var instance: CallEditorCallMenuRunesStatEntry = _a_selected_stats[y]
	if instance == p_instance:
		p_instance.set_active(false)
		_a_data["Stats"][str(y)] = -1
		_a_selected_stats[y] = null
		var dot: CallEditorCallMenuRunesDotEntry = _a_Stats_Dots.get_child(y)
		dot.set_pressed(false)
	else:
		p_instance.set_active(true)
		if instance != null:
			instance.set_active(false)
		_a_data["Stats"][str(y)] = stat
		_a_selected_stats[y] = p_instance
		var dot: CallEditorCallMenuRunesDotEntry = _a_Stats_Dots.get_child(y)
		dot.set_pressed(true)

func _CB_Cache_Handler_Rune_Icon(p_texture: Texture, p_instance: Control, p_is_button: bool, p_tree_id: int, p_side: String) -> void:
	var curr_tree_id: int = _a_data[p_side]["Tree"]
	if p_tree_id == curr_tree_id || curr_tree_id == -1:
		if p_is_button:
			p_instance.set_texture_normal(p_texture)
		else:
			p_instance.set_texture(p_texture)

func _CB_Cache_Handler_Statmod_Icon(p_texture: Texture, p_instance: CallEditorCallMenuRunesStatEntry) -> void:
	p_instance.set_texture_normal(p_texture)
