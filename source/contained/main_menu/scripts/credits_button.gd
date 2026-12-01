extends SquishButton

func _ready() -> void:
	super._ready()
	pressed.connect(on_pressed)

func on_pressed():
	print("Credits button pressed")
