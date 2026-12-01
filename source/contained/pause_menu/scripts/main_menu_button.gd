extends SquishButton

@export_file("*.tscn") var main_menu_scene: String

func _ready() -> void:
	super._ready()
	pressed.connect(on_pressed)

func on_pressed() -> void:
	SaveManager.save_game(SaveManager.SaveMode.Game)
	SaveManager.save_game(SaveManager.SaveMode.Settings)
	get_tree().paused = false
	get_tree().change_scene_to_file(main_menu_scene)
