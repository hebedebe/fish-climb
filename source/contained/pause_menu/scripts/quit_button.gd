extends SquishButton

func _ready() -> void:
	if Utilities.is_web_export():
		queue_free()
	
	super._ready()
	pressed.connect(on_pressed)

func on_pressed() -> void:
	SaveManager.save_game(SaveManager.SaveMode.Game)
	SaveManager.save_game(SaveManager.SaveMode.Settings)
	get_tree().quit()
