extends StaticBody3D

const LEVEL_OST_SCRIPT = preload("res://game/portal/level_ost.gd")

@export var ost_theme: AudioStreamSynchronized
@export_range(-30.0, 0.0, 0.5) var ost_volume_db := 0.0
@export_range(0.1, 5.0, 0.1) var combat_fade_seconds := 0.8
@export_range(0.1, 5.0, 0.1) var calm_fade_seconds := 1.5

func teleport_contents() -> void:
	var player = get_tree().get_first_node_in_group("player")
	player.global_position = global_position
	Global.game_settings["checkpoint"] = player.global_position

func _on_area_3d_body_exited(body: Node3D) -> void:
	if body.is_in_group(&"player") and ost_theme != null:
		_start_level_ost.call_deferred()

func _start_level_ost() -> void:
	if not is_inside_tree() or is_queued_for_deletion():
		return
	var level := get_tree().current_scene
	if level == null or level.is_queued_for_deletion():
		return
	if not level.is_ancestor_of(self) or level.has_node("LevelOST"):
		return
	var ost = LEVEL_OST_SCRIPT.new()
	ost.name = "LevelOST"
	ost.volume_db = ost_volume_db
	ost.combat_fade_seconds = combat_fade_seconds
	ost.calm_fade_seconds = calm_fade_seconds
	ost.add_to_group(&"music")
	level.add_child(ost)
	if not ost.is_inside_tree():
		ost.free()
		return
	ost.start_ost(ost_theme)
