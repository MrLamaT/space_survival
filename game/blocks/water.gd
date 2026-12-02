extends Area3D

var water_filter = preload("res://assets/shaders/filter/f_water.tres")
var water_check := false

@onready var collision: CollisionShape3D = $CollisionShape3D

func _process(_delta: float) -> void:
	var camera := get_viewport().get_camera_3d()
	var filter = get_tree().get_first_node_in_group("filter")
	if camera == null or filter == null:
		return
	var box := collision.shape as BoxShape3D
	if box == null:
		return
	var camera_position := collision.to_local(camera.global_position)
	var half_size := box.size * 0.5
	var inside := (
		absf(camera_position.x) < half_size.x
		and absf(camera_position.y) < half_size.y
		and absf(camera_position.z) < half_size.z
	)
	if inside and not water_check:
		water_check = true
		filter.material_override = water_filter
		filter.visible = true
	elif not inside and water_check:
		water_check = false
		filter.visible = false

func _on_body_entered(_body: Node3D) -> void:
	pass

func _on_body_exited(_body: Node3D) -> void:
	pass
