extends Control
class_name TitleScreenSettingsMenu

func open() -> void:
	set_visible(true)

func close() -> void:
	set_visible(false)

func _on_Save_pressed() -> void:
	# Save Settings
	close()

func _on_Cancel_pressed() -> void:
	close()
