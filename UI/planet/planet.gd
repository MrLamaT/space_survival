extends Node2D

var world = Global.get_world(Global.game_settings.world)

func _on_label_button_pressed(id: String) -> void:
	match id:
		"back":
			$Panel/LabelButton.visible = false
			$Sprite2D.visible = false
			$Panel/Id.visible = false
			$Panel/ScrollContainer.visible = true
			
			$Panel/bonus.visible = false
			$Panel/sim.visible = false
			$Panel/RoP.visible = false
			$Panel/MTR.visible = false

func teleport(res):
	SceneManager.load_scene_with_loading(res)
	Global.close_ui_and_resume_game(self)
