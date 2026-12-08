extends RigidBody3D

## Включает голубой вариант лампы
@export var blue: bool = false

func _ready() -> void:
	if blue:
		var color := Color("#00e5ff")
		$MeshInstance3D/OmniLight3D.light_color = color
		$MeshInstance3D/Sprite3D.modulate = Color(
			color.r, color.g, color.b, 0.35
		)
		var mesh := $MeshInstance3D as MeshInstance3D
		var material := mesh.get_active_material(0) as BaseMaterial3D
		if material:
			material = material.duplicate() as BaseMaterial3D
		else:
			material = StandardMaterial3D.new()
		material.albedo_color = color
		mesh.material_override = material
