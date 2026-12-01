extends CanvasLayer

@export var start_visible: bool = false

func _ready() -> void:
	visible = start_visible

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("toggle_build_overlay"):
		visible = !visible
