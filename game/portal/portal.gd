extends StaticBody3D

func teleport_contents():
	var player = get_tree().get_first_node_in_group("player")
	player.global_position = self.global_position
	Global.game_settings["checkpoint"] = player.global_position
