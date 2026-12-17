extends Node

var world = Global.get_world(Global.game_settings.world)

@export var env_scene: PackedScene
@export var portal: Node3D
## Оружие по слотам. "inv" берёт значение из сохранения, пустая строка оставляет слот как есть.
@export var weapons: Array[String] = ["Vibro Spike", "Taser", "Breaker", "Hornet", "Impulse"]
## Записывает позицию игрока после начальной настройки карты как точку возврата.
@export var player_checkpoint: bool = false
## Ниже этой мировой координаты Y игрок получает урон и возвращается к контрольной точке.
@export var player_min_y_checkpoint: float = -5.0
@export var spawn_panel: bool = false
@export var earth_color: Color = Color("323f18")

func _ready() -> void:
	if env_scene:
		var env_instance = env_scene.instantiate()
		add_child(env_instance)
	if portal:
		portal.teleport_contents()
	for slot_index in range(weapons.size()):
		var weapon_key = weapons[slot_index]
		if weapon_key != "":
			var slot_number = slot_index + 1 
			if weapon_key == "inv":
				$Player.weapon_system.weapon_slots[slot_number] = world["weapon"][slot_index]
			else:
				$Player.weapon_system.weapon_slots[slot_number] = weapon_key
	if weapons.size() > 0:
		$Player.weapon_system.equip_weapon($Player.weapon_system.weapon_slots.get(1, ""))
	if player_checkpoint:
		Global.game_settings["checkpoint"] = $Player.global_position
	Global.game_settings["min_y"] = player_min_y_checkpoint
	$Player.spawnPanel = spawn_panel
	var earth = preload("res://assets/material/earth.tres")
	earth.albedo_color = earth_color
