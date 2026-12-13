extends RigidBody3D

@export var isHide: bool = false
var inside: bool = false

func _ready() -> void:
	if isHide:
		add_to_group("interactive_objects")

func _input(_event: InputEvent):
	if Input.is_action_just_pressed("+e") and inside:
		var player = get_tree().get_first_node_in_group("player")
		inside = false
		$CollisionShape3D.disabled = false
		player.set_movement_enabled(true)
		player.global_position = $Marker3D.global_position

func trigger_interaction():
	if !inside:
		var player = get_tree().get_first_node_in_group("player")
		inside = true
		$CollisionShape3D.disabled = true
		player.set_movement_enabled(false)
		player.global_position = global_position
		$open.play()
