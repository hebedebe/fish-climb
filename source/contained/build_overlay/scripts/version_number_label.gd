extends Label

func _ready() -> void:
	text = "Build %s (%s)" % [
		ProjectSettings.get_setting("application/config/version"),
		OS.get_name()
	]
	print("Got version number ", text)
