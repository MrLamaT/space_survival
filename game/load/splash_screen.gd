extends Control

@onready var textures: Array[Texture2D] = [
	preload("res://assets/level/planet1_1.png"),
	preload("res://assets/level/planet1_2.png"),
	preload("res://assets/level/planet1_3.png"),
	preload("res://assets/level/planet1_4.png"),
	preload("res://assets/level/planet11_4.png")
]

func _ready():
	await get_tree().process_frame 
	if textures.size() > 0:
		var random_texture = textures[randi() % textures.size()]
		$Panel/TextureRect.texture = random_texture
	await get_tree().create_timer(2.0).timeout 
	TranslationServer.set_locale(Global.game_settings["gui_settings"]["Language"])
	SceneManager.load_scene_with_loading("res://game/rooms/main.tscn")
