extends Control
class_name CallEditorSettingsMenuLocalization

signal closed(p_table: Array[Dictionary], p_locales: Array[String], p_rows: int, p_columns: int)

var _a_Table_Idx_Scene: PackedScene = preload("res://Scenes/Call_Editor/Settings/Menus/Localization/Table_Idx.tscn")
var _a_Delete_Button_Scene: PackedScene = preload("res://Scenes/Call_Editor/Settings/Menus/Localization/Delete_Button.tscn")

@onready var _a_Return: Button = get_node("VBox/Return")
@onready var _a_Columns: HBoxContainer = get_node("VBox/VBox/Scroll/HBox/VBox/Columns")
@onready var _a_HDelete_Buttons: HBoxContainer = get_node("VBox/VBox/Scroll/HBox/VBox/HDelete_Buttons")
@onready var _a_Row_Add: Button = get_node("VBox/VBox/Scroll/HBox/VBox/Add")
@onready var _a_VDelete_Buttons: VBoxContainer = get_node("VBox/VBox/Scroll/HBox/VDelete_Buttons")
@onready var _a_Column_Add: Button = get_node("VBox/VBox/Scroll/HBox/Add")
@onready var _a_Select_Locale: CallEditorSettingsMenuLocalizationSelectLocale = get_node("Select_Locale")

var _a_rows: int
var _a_columns: int
var _a_size = Vector2(400, 100)
var _a_row_idxs: Array = []
var _a_column_idxs: Array = []
var _a_selected: CallEditorSettingsMenuLocalizationTableIdx = null
var _a_table: Array[Dictionary] = []
var _a_locales: Array[String] = []

func _ready() -> void:
	_a_Return.pressed.connect(_on_Return_pressed)
	_a_Row_Add.pressed.connect(_on_Row_Add_pressed)
	_a_Column_Add.pressed.connect(_on_Column_Add_pressed)
	_a_Select_Locale.locale_selected.connect(_on_Table_Idx_locale_changed)

func open(p_data: Dictionary) -> void:
	if p_data.is_empty():
		# Table was never created
		_a_Select_Locale.instantiate_locales()
		_create_table(3, 3)
	else:
		_a_rows = p_data["Rows"]
		_a_columns = p_data["Columns"]
		_a_table.assign(p_data["Table"])
		_a_locales.assign(p_data["Locales"])
		
		_a_Select_Locale.instantiate_locales(_a_locales)
		_create_table(_a_rows, _a_columns)
	
	show()

func close() -> void:
	closed.emit(_a_table, _a_locales, _a_rows, _a_columns)
	
	_a_Select_Locale.delete_locales()
	_clear_table()
	hide()

func _create_table(p_rows: int, p_columns: int) -> void:
	_init_delete_buttons()
	
	for x: int in p_rows:
		var vbox: VBoxContainer = _instantiate_vbox()
		vbox.custom_minimum_size = _a_size
		var vsep: VSeparator = _instantiate_vsep()
		
		_a_column_idxs.push_back([vbox, vsep])
		
		for y: int in p_columns:
			var table_idx: CallEditorSettingsMenuLocalizationTableIdx = _instantiate_table_idx()
			var hsep: HSeparator = _instantiate_hsep()
			table_idx.set_x(x)
			table_idx.set_y(y)
			
			_a_row_idxs.push_back([table_idx, hsep])
			
			if x == 0 && y == 0:
				table_idx.set_mode.call_deferred("Top_Left")
			
			if y > 0:
				table_idx.set_mode.call_deferred("Input")
				if x == 0:
					table_idx.text_changed.connect(_on_Table_Idx_text_changed.bind(table_idx, "ID"))
				else:
					table_idx.text_changed.connect(_on_Table_Idx_text_changed.bind(table_idx, "Key"))
			
			if x > 0 && y == 0:
				table_idx.set_mode.call_deferred("Select_Locale")
				table_idx.button_pressed.connect(_on_Table_Idx_button_pressed.bind(table_idx))
			
			if _a_table.size() >= y:
				if x == 0 && y > 0:
					# IDs
					var ID: String = _a_table[y - 1].keys()[0]
					table_idx.set_text.call_deferred(ID)
				
				if _a_locales.size() >= x:
					if x > 0 && y > 0:
						# Text from Locale of ID
						var ID = _a_table[y - 1].keys()[0]
						var locale: String = _a_locales[x - 1]
						var text: String = _a_table[y - 1][ID][locale]
						table_idx.set_text.call_deferred(text)
			
			if _a_locales.size() >= x:
				if x > 0 && y == 0:
					# Locales
					var locale: String = _a_locales[x - 1]
					table_idx.set_locale.call_deferred(locale)
			
			vbox.add_child(table_idx)
			vbox.add_child(hsep)
		
		_a_Columns.add_child(vbox)
		_a_Columns.add_child(vsep)
	
	for x: int in p_rows - 1:
		_add_delete_button("Row")
	for y: int in p_columns - 1:
		_add_delete_button("Column")
	
	_a_rows = p_rows
	_a_columns = p_columns
	
	_update_delete_idxs()

func _init_delete_buttons() -> void:
	var h_control: Control = Control.new()
	h_control.custom_minimum_size = Vector2(_a_size.x - 185, 0)
	_a_HDelete_Buttons.add_child(h_control)
	
	var v_control: Control = Control.new()
	v_control.custom_minimum_size = Vector2(0, _a_size.y - 10)
	_a_VDelete_Buttons.add_child(v_control)

func _add_delete_button(p_type: String) -> void:
	var instance: CallEditorSettingsMenuLocalizationDeleteButton = _a_Delete_Button_Scene.instantiate()
	instance.tree_exited.connect(_on_Delete_Node_tree_exited)
	match p_type:
		"Row":
			instance.pressed.connect(_on_Table_delete_pressed.bind(instance, "Column"))
			_a_HDelete_Buttons.add_child(instance)
		"Column":
			instance.pressed.connect(_on_Table_delete_pressed.bind(instance, "Row"))
			_a_VDelete_Buttons.add_child(instance)

func _update_delete_idxs() -> void:
	for i: int in range(1, _a_columns):
		var instance: CallEditorSettingsMenuLocalizationDeleteButton = _a_VDelete_Buttons.get_child(i)
		var idxs: Array[int] = _get_row_idxs(i)
		instance.set_idxs(idxs)
	
	for i: int in range(1, _a_rows):
		var instance: CallEditorSettingsMenuLocalizationDeleteButton = _a_HDelete_Buttons.get_child(i)
		var idxs: Array[int] = _get_column_idxs(i)
		instance.set_idxs(idxs)

func _add_empty_row() -> void:
	_a_columns += 1
	
	for x: int in _a_rows:
		var vbox: VBoxContainer = _a_column_idxs[x][0]
		var table_idx: CallEditorSettingsMenuLocalizationTableIdx = _instantiate_table_idx()
		var hsep: HSeparator = _instantiate_hsep()
		table_idx.set_mode.call_deferred("Input")
		if x == 0:
			table_idx.text_changed.connect(_on_Table_Idx_text_changed.bind(table_idx, "ID"))
		else:
			table_idx.text_changed.connect(_on_Table_Idx_text_changed.bind(table_idx, "Key"))
		table_idx.set_x(x)
		table_idx.set_y(_a_columns - 1)
		
		_a_row_idxs.insert((_a_columns - 1) + x * _a_columns, [table_idx, hsep])
		
		vbox.add_child(table_idx)
		vbox.add_child(hsep)
	
	_add_delete_button("Column")
	_update_delete_idxs()

func _add_empty_column() -> void:
	_a_rows += 1
	
	var vbox: VBoxContainer = _instantiate_vbox()
	vbox.custom_minimum_size = _a_size
	var vsep: VSeparator = _instantiate_vsep()
	
	for y: int in _a_columns:
		var table_idx: CallEditorSettingsMenuLocalizationTableIdx = _instantiate_table_idx()
		var hsep: HSeparator = _instantiate_hsep()
		table_idx.set_x(_a_rows - 1)
		table_idx.set_y(y)
		
		_a_row_idxs.push_back([table_idx, hsep])
		
		if y == 0:
			table_idx.set_mode.call_deferred("Select_Locale")
			table_idx.button_pressed.connect(_on_Table_Idx_button_pressed.bind(table_idx))
		else:
			table_idx.set_mode.call_deferred("Input")
			table_idx.text_changed.connect(_on_Table_Idx_text_changed.bind(table_idx, "Key"))
		
		vbox.add_child(table_idx)
		vbox.add_child(hsep)
	
	_a_column_idxs.push_back([vbox, vsep])
	
	_a_Columns.add_child(vbox)
	_a_Columns.add_child(vsep)
	
	_add_delete_button("Row")
	_update_delete_idxs()

func _get_row_idxs(p_row: int) -> Array[int]:
	var idxs: Array[int] = []
	var start: int = p_row
	var end: int = _a_columns * _a_rows
	var step: int = _a_columns
	for i: int in range(start, end, step):
		idxs.push_back(i)
	
	return idxs

func _get_column_idxs(p_column: int) -> Array[int]:
	return [p_column]

func _get_row_key_nodes(p_row: int) -> Array[CallEditorSettingsMenuLocalizationTableIdx]:
	var nodes: Array[CallEditorSettingsMenuLocalizationTableIdx] = []
	var start: int = p_row + _a_columns
	var end: int = _a_columns * _a_rows
	var step: int = _a_columns
	for i: int in range(start, end, step):
		nodes.push_back(_a_row_idxs[i][0])
	
	return nodes

func _get_column_key_nodes(p_column: int) -> Array[CallEditorSettingsMenuLocalizationTableIdx]:
	var nodes: Array[CallEditorSettingsMenuLocalizationTableIdx] = []
	var start: int = p_column * _a_columns + 1
	var end: int = (p_column + 1) * _a_columns
	var step: int = 1
	for i: int in range(start, end, step):
		nodes.push_back(_a_row_idxs[i][0])
	
	return nodes

func _get_column_locale(p_row: int) -> String:
	var idx: int = p_row * _a_columns
	var table_idx: CallEditorSettingsMenuLocalizationTableIdx = _a_row_idxs[idx][0]
	var locale: String = table_idx.get_locale()
	
	return locale

func _get_row_ID(p_column: int) -> String:
	var table_idx: CallEditorSettingsMenuLocalizationTableIdx = _a_row_idxs[p_column][0]
	var ID: String = table_idx.get_text()
	
	return ID

func _delete_idxs(p_idxs: Array[int], p_type: String) -> void:
	var row_offset: int = 0
	var column_offset: int = 0
	for idx: int in p_idxs:
		var row: int = idx - row_offset
		var column: int = idx - column_offset
		var nodes: Array
		match p_type:
			"Row": nodes = _a_row_idxs[row]
			"Column": nodes = _a_column_idxs[column]
		
		for node: Control in nodes:
			node.queue_free()
		
		match p_type:
			"Row":
				_a_row_idxs.remove_at(row)
				row_offset += 1
			"Column":
				_a_column_idxs.remove_at(column)
				column_offset += 1
				
				var start: int = idx * _a_columns
				var end: int = start + _a_columns
				var step: int = 1
				for i: int in range(start, end, step):
					var new_idx: int = i - row_offset
					_a_row_idxs.remove_at(new_idx)
					row_offset += 1
	
	match p_type:
		"Column": _a_rows -= 1
		"Row": _a_columns -= 1

func _update_idx_positions() -> void:
	for x: int in _a_rows:
		for y: int in _a_columns:
			var idx: int = x * _a_columns + y
			var table_idx: CallEditorSettingsMenuLocalizationTableIdx = _a_row_idxs[idx][0]
			table_idx.set_x(x)
			table_idx.set_y(y)

func _clear_table() -> void:
	for child: Control in _a_VDelete_Buttons.get_children():
		child.queue_free()
	for child: Control in _a_HDelete_Buttons.get_children():
		child.queue_free()
	for child: Control in _a_Columns.get_children():
		child.queue_free()
	
	_a_rows = -1
	_a_columns = -1
	_a_row_idxs.clear()
	_a_column_idxs.clear()
	_a_table = []

func _instantiate_vbox(p_sep: int = 0) -> VBoxContainer:
	var instance: VBoxContainer = VBoxContainer.new()
	instance.set("theme_override_constants/separation", p_sep)
	
	return instance

func _instantiate_vsep() -> VSeparator:
	var instance: VSeparator = VSeparator.new()
	instance.set("theme_override_constants/separation", 0)
	
	return instance

func _instantiate_table_idx() -> CallEditorSettingsMenuLocalizationTableIdx:
	var instance: CallEditorSettingsMenuLocalizationTableIdx = _a_Table_Idx_Scene.instantiate()
	instance.set_custom_minimum_size(_a_size)
	
	return instance

func _instantiate_hsep() -> HSeparator:
	var instance: HSeparator = HSeparator.new()
	instance.set("theme_override_constants/separation", 0)
	
	return instance

func _on_Return_pressed() -> void:
	close()

func _on_Row_Add_pressed() -> void:
	_add_empty_row()

func _on_Column_Add_pressed() -> void:
	_add_empty_column()

func _on_Table_Idx_locale_changed(p_locale: String) -> void:
	var prev_locale: String = _a_selected.get_locale()
	var key_nodes: Array[CallEditorSettingsMenuLocalizationTableIdx] = _get_column_key_nodes(_a_selected.get_x())
	if !prev_locale.is_empty():
		_a_Select_Locale.show_locale(prev_locale)
		_a_locales.erase(prev_locale)
	
	_a_locales.insert(_a_selected.get_x() - 1, p_locale)
	
	for node: CallEditorSettingsMenuLocalizationTableIdx in key_nodes:
		var ID: String = _get_row_ID(node.get_y())
		if !ID.is_empty():
			if !prev_locale.is_empty():
				_a_table[node.get_y() - 1][ID].erase(prev_locale)
			_a_table[node.get_y() - 1][ID][p_locale] = node.get_text()
	
	_a_selected.set_locale(p_locale)

func _on_Delete_Node_tree_exited() -> void:
	_update_delete_idxs()

func _on_Table_Idx_button_pressed(p_table_idx: CallEditorSettingsMenuLocalizationTableIdx) -> void:
	_a_selected = p_table_idx
	_a_Select_Locale.popup_centered(Vector2(480, 688))

func _on_Table_Idx_text_changed(p_text: String, p_table_idx: CallEditorSettingsMenuLocalizationTableIdx, p_type: String) -> void:
	var column: int = p_table_idx.get_y()
	if p_type == "ID":
		var prev_text: String = p_table_idx.get_text()
		if !prev_text.is_empty():
			if _a_table.size() > column - 1:
				_a_table[column - 1].erase(prev_text)
		
		if p_text.is_empty():
			if _a_table.size() > column - 1:
				_a_table.remove_at(column - 1)
			return
		
		if _a_table.size() > column - 1:
			_a_table[column - 1] = {}
			_a_table[column - 1][p_text] = {}
		else:
			_a_table.insert(column - 1, {})
		
		var key_nodes: Array[CallEditorSettingsMenuLocalizationTableIdx] = _get_row_key_nodes(column)
		for node: CallEditorSettingsMenuLocalizationTableIdx in key_nodes:
			var x: int = node.get_x()
			var locale: String = _get_column_locale(x)
			if !locale.is_empty():
				if _a_table.size() > column - 1:
					if !_a_table[column - 1].is_empty():
						_a_table[column - 1][p_text][locale] = node.get_text()
	
	elif p_type == "Key":
		var row: int = p_table_idx.get_x()
		var locale: String = _get_column_locale(row)
		var ID: String = _get_row_ID(column)
		if _a_table.size() > column - 1:
			if !_a_table[column - 1].is_empty():
				if !locale.is_empty():
					_a_table[column - 1][ID][locale] = p_text

func _on_Table_delete_pressed(p_instance: CallEditorSettingsMenuLocalizationDeleteButton, p_type: String) -> void:
	var idxs: Array[int] = p_instance.get_idxs()
	if p_type == "Row":
		var column: int = idxs[0]
		if _a_table.size() > column - 1:
			_a_table.remove_at(column - 1)
	
	elif p_type == "Column":
		var row: int = idxs[0]
		var locale: String = _get_column_locale(row)
		if !locale.is_empty():
			_a_locales.erase(locale)
			_a_Select_Locale.show_locale(locale)
		
		for entry: Dictionary in _a_table:
			if !entry.is_empty():
				for key: String in entry:
					if entry[key].has(locale):
						entry[key].erase(locale)
	
	_delete_idxs(idxs, p_type)
	p_instance.queue_free()
	_update_idx_positions()
