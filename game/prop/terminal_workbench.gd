extends RigidBody3D

func trigger_interaction() -> void:
	var player = get_tree().get_first_node_in_group("player")
	if player != null:
		player.openUI("skins")

func _on_mouse_entered() -> void:
	$ScreenEmblem.shaded = false
	$ChamberLight.light_energy = 0.9

func _on_mouse_exited() -> void:
	$ScreenEmblem.shaded = true
	$ChamberLight.light_energy = 0.42
