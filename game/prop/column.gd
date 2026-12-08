extends RigidBody3D

const IDLE_ICON_COLOR := Color(0.9, 0.9, 0.9)

# Имя файла, который сейчас играет на этой колонке.
var current_track := ""

@onready var _music_player: AudioStreamPlayer3D = $MusicPlayer
@onready var _icons: Array[Sprite3D] = [$Sprite3D, $Sprite3D2]

func _ready() -> void:
	_set_hovered(false)

func trigger_interaction():
	var player = get_tree().get_first_node_in_group("player")
	player.openUI("music")
	var menu = player.get_node_or_null("head/Camera3D/music")
	menu.set_selected_track(current_track)
	var handler := _on_track_selected.bind(menu)
	if not menu.track_selected.is_connected(handler):
		menu.track_selected.connect(handler)

func _on_track_selected(file_name: String, menu) -> void:
	_toggle_track(file_name)
	menu.set_selected_track(current_track)

# Повторный выбор текущего трека останавливает музыку на этой колонке.
func _toggle_track(file_name: String) -> void:
	if file_name == current_track:
		_music_player.stop()
		_music_player.stream = null
		current_track = ""
		return
	var track := AudioStreamMP3.load_from_file("user://music/".path_join(file_name))
	if track == null:
		push_warning("Не удалось открыть трек: " + file_name)
		return
	track.loop = true
	_music_player.stream = track
	current_track = file_name
	_music_player.play()

func _on_mouse_entered() -> void:
	_set_hovered(true)

func _on_mouse_exited() -> void:
	_set_hovered(false)

func _set_hovered(hovered: bool) -> void:
	for icon in _icons:
		icon.modulate = Color.WHITE if hovered else IDLE_ICON_COLOR
		icon.shaded = not hovered
