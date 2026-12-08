extends RigidBody3D

	## Вертикальная скорость после отскока в метрах в секунду.
@export var jump_force: float = 8.5
@onready var audio_player: AudioStreamPlayer3D = $AudioStreamPlayer3D

func _on_top_detection_entered(body):
	if body is CharacterBody3D:
		_activate_spring(body)
		if body.is_in_group("player"):
			body.force_stand_up()

func _activate_spring(body: CharacterBody3D):
	audio_player.play()
	body.velocity.y = jump_force
	var horizontal_force = Vector3(
		randf_range(-2.0, 2.0),
		0,
		randf_range(-2.0, 2.0)
	) * 0.5
	body.velocity += horizontal_force
