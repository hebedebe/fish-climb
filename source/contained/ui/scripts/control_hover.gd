@icon("res://addons/at-icons/control/stars.svg")
class_name ControlHover extends Control

var hovering := false

var parent: Control

func _init() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	size = Vector2.ZERO
	set_anchors_and_offsets_preset(Control.PRESET_CENTER)

func _ready() -> void:
	parent = get_parent_control()
	parent.offset_transform_enabled = true
	parent.mouse_entered.connect(on_start_hover)
	parent.mouse_exited.connect(on_stop_hover)

func on_start_hover() -> void:
	hovering = true
	var tween = create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_ELASTIC)
	tween.tween_property(parent, "offset_transform_position", Vector2(0,-5), 0.5)
	tween.play()
	
func on_stop_hover() -> void:
	if !hovering: return
	hovering = false
	var tween = create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_ELASTIC)
	tween.tween_property(parent, "offset_transform_position", Vector2.ZERO, 0.5)
	tween.play()
