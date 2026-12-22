extends Node

@export_file("*.tscn") var play_scene: String
@export_group("Preloading")
@export var preload_scenes: bool = true
@export_file("*.tscn") var scenes_to_preload: Array[String]

func _ready() -> void:
	SaveManager.saving_enabled = false
	SaveManager.loading_enabled = false
	
	if preload_scenes:
		print("preloading scenes..")
		for scene in scenes_to_preload:
			ResourceLoader.load_threaded_request(scene)
	
	if DiscordRpcManager.RpcEnabled():
		await get_tree().create_timer(0.1).timeout
		DiscordRPC.details = "On the main menu."
		DiscordRPC.refresh()

func play():
	print("Play")
	get_tree().change_scene_to_file(play_scene)
