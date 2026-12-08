extends Control

@onready var _panel: Panel = $Panel
@onready var _normal_style: StyleBox = _panel.get_theme_stylebox("panel")


func set_selected(selected: bool) -> void:
	if not selected:
		_panel.add_theme_stylebox_override("panel", _normal_style)
		return
	var style := _normal_style.duplicate() as StyleBoxFlat
	style.bg_color = Color("#800e21")
	style.border_color = Color.WHITE
	style.set_border_width_all(2)
	_panel.add_theme_stylebox_override("panel", style)

func _on_button_mouse_entered() -> void:
	scale = Vector2(1.1, 1.1)

func _on_button_mouse_exited() -> void:
	scale = Vector2(1.0, 1.0)
