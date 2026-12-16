extends RigidBody3D

func trigger_interaction():
	var player = get_tree().get_first_node_in_group("player")
	player.openUI("skins")

func _on_mouse_entered() -> void:
	$Node3D/CSGCombiner3D/box.visible = true
	$Node3D/ChamberLight.visible = true
	$Node3D/Sprite3D.visible = true

func _on_mouse_exited() -> void:
	$Node3D/CSGCombiner3D/box.visible = false
	$Node3D/ChamberLight.visible = false
	$Node3D/Sprite3D.visible = false
