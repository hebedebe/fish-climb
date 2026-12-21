extends CheckBox

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(on_pressed)
	on_pressed()
	
func on_pressed() -> void:
	if button_pressed:
		SettingsManager.set_graphics_setting(&"shadows_enabled", true)
	else:
		SettingsManager.set_graphics_setting(&"shadows_enabled", false)
