extends SquishButton


func _ready() -> void:
	pressed.connect(on_pressed)

func on_pressed():
	var pause_event := InputEventAction.new()
	pause_event.action = "pause"
	pause_event.pressed = true
	Input.parse_input_event(pause_event)
	print("pause menu button pressed")
