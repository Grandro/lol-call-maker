extends TextureButton
class_name CallEditorSettingsMenuLocalizationDeleteButton

var _a_idxs: Array[int] = []

func set_idxs(p_idxs: Array[int]) -> void:
	_a_idxs = p_idxs

func get_idxs() -> Array[int]:
	return _a_idxs
