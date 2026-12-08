extends Node3D

## Уровень радиации этого источника в пределах min_distance.
@export var max_radiation_level: float = 3.0
## Радиус зоны с максимальным уровнем радиации в единицах сцены.
@export var min_distance: float = 2.0 
## Расстояние, на котором уровень радиации падает до нуля.
@export var max_distance: float = 15.0
@export var influence_radius: float = 20.0
## Интервал между щелчками при максимальном уровне, в секундах.
@export var geiger_interval_min: float = 0.1
## Интервал между щелчками при слабом, но слышимом уровне, в секундах.
@export var geiger_interval_max: float = 2.0   # Максимальный интервал при уровне 1 (медленно)

var player: Node3D = null
var current_radiation: float = 0.0

# Время, накопленное с последнего щелчка. Сбрасывается при выходе из слышимой зоны.
var geiger_timer: float = 0.0
var geiger_interval: float = 2.0

@onready var geiger: AudioStreamPlayer2D = $geiger

func _ready():
	player = get_tree().get_first_node_in_group("player")
	if geiger:
		geiger.stop()
		geiger_interval = geiger_interval_max

func _process(delta):
	if player == null:
		return
	var distance = global_position.distance_to(player.global_position)
	if distance > influence_radius:
		if current_radiation > 0:
			current_radiation = 0.0
		return
	if distance >= max_distance:
		current_radiation = 0.0
	else:
		var normalized_distance = clamp((distance - min_distance) / (max_distance - min_distance), 0.0, 1.0)
		current_radiation = max_radiation_level * (1.0 - normalized_distance)
		if distance <= min_distance:
			current_radiation = max_radiation_level
	update_geiger_sound(delta)

# Ускоряет щелчки с ростом уровня и сбрасывает таймер, когда уровень падает ниже порога слышимости.
func update_geiger_sound(delta):
	if not geiger:
		return
	var local_level = get_local_radiation_level()
	if local_level < 0.1:
		geiger.stop()
		geiger_timer = 0.0
		return
	var normalized_level = clamp((local_level - 1.0) / 2.0, 0.0, 1.0)
	geiger_interval = geiger_interval_max - (geiger_interval_max - geiger_interval_min) * normalized_level
	geiger_timer += delta
	if geiger_timer >= geiger_interval:
		geiger_timer = 0.0
		geiger.play()

func get_local_radiation_level() -> float:
	return current_radiation
