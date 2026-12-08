extends Node2D

# Сообщает имя MP3-файла, выбранного в списке.
signal track_selected(file_name: String)

@onready var vbox_container = $Panel/ScrollContainer/VBoxContainer
@onready var path_label = $Panel/path

var _selected_file_name := ""

const MUSIC_SLOT_SCENE = preload("res://UI/music/music_slot.tscn")

func set_selected_track(file_name: String) -> void:
	_selected_file_name = file_name
	for slot in vbox_container.get_children():
		var selected: bool = file_name != "" and str(slot.get_meta("file_name", "")) == file_name
		slot.call("set_selected", selected)

func _ready() -> void:
	var music_path = ProjectSettings.globalize_path("user://") + "music/"
	path_label.text = music_path
	var dir = DirAccess.open("user://")
	if not dir.dir_exists("music"):
		dir.make_dir("music")
	load_music_files()

func _on_label_button_pressed(_id: String) -> void:
	load_music_files()

func load_music_files() -> void:
	for child in vbox_container.get_children():
		child.queue_free()
	var music_dir = DirAccess.open("user://music/")
	if not music_dir:
		print("Не удалось открыть папку с музыкой")
		return
	var files = music_dir.get_files()
	files.sort()
	for file in files:
		if file.to_lower().ends_with(".mp3"):
			var slot = MUSIC_SLOT_SCENE.instantiate()
			var file_name = file.get_basename()
			if slot.has_node("Panel/Label"):
				slot.get_node("Panel/Label").text = file_name
			load_cover(slot, file_name)
			slot.set_meta("file_path", "user://music/" + file)
			slot.set_meta("file_name", file)
			if slot.has_node("Panel/Button"):
				var button = slot.get_node("Panel/Button")
				button.pressed.connect(_on_slot_button_pressed.bind(slot))
			vbox_container.add_child(slot)
			slot.set_selected(file == _selected_file_name)

func load_cover(slot: Control, file_name: String) -> void:
	var cover_extensions = [".jpg", ".jpeg", ".png", ".webp"]
	var music_dir = "user://music/"
	var card = slot.get_node("Panel/card")
	for ext in cover_extensions:
		var cover_path = music_dir + file_name + ext
		if FileAccess.file_exists(cover_path):
			var image = Image.load_from_file(ProjectSettings.globalize_path(cover_path))
			if image:
				var texture = ImageTexture.create_from_image(image)
				card.texture = texture
				return  
	card.texture = preload("res://assets/icon/note.png")

func _on_slot_button_pressed(slot: Control) -> void:
	var file_name := str(slot.get_meta("file_name", ""))
	if not file_name.is_empty():
		track_selected.emit(file_name)
