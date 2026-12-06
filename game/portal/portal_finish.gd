extends StaticBody3D

@export var level = 0

@onready var label = $Label
@onready var label_animation: AnimationPlayer = $Label/AnimationPlayer
@onready var timer: Timer = $Timer

@onready var casing_animation: AnimationPlayer = $AnimationPlayer2
@onready var teleport_animation: AnimationPlayer = $AnimationPlayer
@onready var teleport_sound: AudioStreamPlayer2D = $AudioStreamPlayer2D2

@onready var cubes: Array[MeshInstance3D] = [
	$Cube/MeshInstance3D,
	$Cube2/MeshInstance3D,
	$Cube3/MeshInstance3D,
	$Cube4/MeshInstance3D,
]

var world = Global.get_world(Global.game_settings.world)
var is_animating: bool = false  # Блокирует повторный запуск телепортации.
var win_anim: bool = false # Первое появление меню победы уже запущено.
var player = null

# При cont == 1 опускаем кожух, иначе проигрываем анимацию в обратную сторону.
func casing(cont):
	if cont == 1:
		casing_animation.play("downC")
	else:
		casing_animation.play("downC", -1, -1.0, true)

func teleport(map):
	if is_animating:
		return
	is_animating  = true
	casing(1)
	await get_tree().create_timer(2).timeout
	teleport_animation.play("teleport")
	await get_tree().create_timer(1).timeout
	player.get_node("head/Camera3D/Teleport").teleport()
	await get_tree().create_timer(2).timeout
	teleport_sound.play()
	await get_tree().create_timer(1).timeout
	print("бум")
	SceneManager.load_scene_with_loading(map)

func _on_label_button_pressed(id: String) -> void:
	match id:
		"map":
			label_animation.play("RESET")
			player.openUI("planet")
		"skin":
			label_animation.play("RESET")
			player.openUI("skins")
		"next":
			label_animation.play("RESET")
			Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
			timer.stop()
			teleport(Global.level.get(level + 1))

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		player = body
		if !win_anim:
			label_animation.play("vis")
			win_anim = true
		if world["level"] <= level:
			world["level"] = level + 1
		Global.save(Global.game_settings["world"])
		body.set_movement_enabled(false)
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		body.global_position = global_position
		timer.start()

# Если другой интерфейс закрыт, возвращаем курсор и при необходимости снова показываем меню победы.
func _on_timer_timeout() -> void:
	if !Global.game_settings["UI"]:
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		if !label.visible:
			label_animation.play("vis")
