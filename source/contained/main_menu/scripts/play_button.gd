extends Button

func _ready() -> void:
	pressed.connect(on_pressed)

func on_pressed():
	print("Play button pressed")
