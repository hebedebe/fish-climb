extends Button

func _ready() -> void:
	pressed.connect(on_pressed)

func on_pressed():
	print("Quit button pressed")
	get_tree().quit()
