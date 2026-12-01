extends Node

@export_file("*.tscn") var play_scene: String
@export_file("*.tscn") var scenes_to_preload: Array[String]

func _ready() -> void:
	print("preloading scenes..")
	for scene in scenes_to_preload:
		ResourceLoader.load_threaded_request(scene)

func play():
	print("Play")
	get_tree().change_scene_to_file(play_scene)
