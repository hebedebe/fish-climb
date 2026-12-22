extends Node

func _ready():
	if not RpcEnabled():
		print("Aborting Discord RPC setup")
		return
	
	DiscordRPC.app_id = 1584424616531853464 # Application ID
	DiscordRPC.details = "Loading..."
	DiscordRPC.state = ""
	DiscordRPC.large_image = "fish" # Image key from "Art Assets"
	#DiscordRPC.large_image_text = "Try it now!"
	#DiscordRPC.small_image = "boss" # Image key from "Art Assets"
	#DiscordRPC.small_image_text = "Fighting the end boss! D:"

	DiscordRPC.start_timestamp = int(Time.get_unix_time_from_system()) # "02:46 elapsed"
	# DiscordRPC.end_timestamp = int(Time.get_unix_time_from_system()) + 3600 # +1 hour in unix time / "01:00:00 remaining"

	DiscordRPC.refresh() # Always refresh after changing the values!

func RpcEnabled() -> bool:
	return (not Utilities.is_web_export()) and type_exists("DiscordRPC")
