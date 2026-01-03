extends TabContainer
class_name TitleScreenInfoMenu

const _a_TAB_NAMES: Array[String] = ["General", "Links", "Thanks", "Policies"]

@onready var _a_General_Desc: RichTextLabel = get_node("General/Desc")
@onready var _a_Links_Desc: RichTextLabel = get_node("Links/Desc")
@onready var _a_Thanks_Desc: RichTextLabel = get_node("Thanks/Desc")

func _ready() -> void:
	_a_General_Desc.meta_clicked.connect(_on_meta_clicked)
	_a_Links_Desc.meta_clicked.connect(_on_meta_clicked)
	_a_Thanks_Desc.meta_clicked.connect(_on_meta_clicked)
	
	hide()

func open() -> void:
	_set_tabs_names()
	show()

func close() -> void:
	hide()

func _set_tabs_names() -> void:
	for i: int in get_tab_count():
		var tab_name: String = _a_TAB_NAMES[i]
		set_tab_title(i, "INFO_TABNAME_%s" % tab_name.to_upper())

func _on_meta_clicked(p_meta: String) -> void:
	OS.shell_open(p_meta)
