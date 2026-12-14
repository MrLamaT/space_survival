extends AudioStreamPlayer

const CALM := 0
const COMBAT := 1
const WAVE_GROUP := &"enemy_wave"
var combat_fade_seconds := 0.8
var calm_fade_seconds := 1.5
var _source_theme: AudioStreamSynchronized
var _mix_stream: AudioStreamSynchronized
var _combat_mix := 0.0

func _ready() -> void:
	set_process(false)

func start_ost(ost_theme: AudioStreamSynchronized) -> void:
	if (
		ost_theme.stream_count != 2
		or ost_theme.get_sync_stream(CALM) == null
		or ost_theme.get_sync_stream(COMBAT) == null
	):
		push_warning("В теме OST нужны два потока: обычный и боевой.")
		return
	_source_theme = ost_theme
	_mix_stream = ost_theme.duplicate() as AudioStreamSynchronized
	stream = _mix_stream
	_combat_mix = 1.0 if _has_wave_enemies() else 0.0
	_apply_music_mix()
	play()
	set_process(true)

func _process(delta: float) -> void:
	var in_combat := _has_wave_enemies()
	var target_mix := 1.0 if in_combat else 0.0
	if _combat_mix == target_mix:
		return
	var fade_seconds := combat_fade_seconds if in_combat else calm_fade_seconds
	_combat_mix = move_toward(_combat_mix, target_mix, delta / fade_seconds)
	_apply_music_mix()

func _has_wave_enemies() -> bool:
	for member in get_tree().get_nodes_in_group(WAVE_GROUP):
		if member.is_in_group(&"enemy") and not member.is_queued_for_deletion():
			return true
	return false

func _apply_music_mix() -> void:
	var calm_db := _source_theme.get_sync_stream_volume(CALM)
	var combat_db := _source_theme.get_sync_stream_volume(COMBAT)
	_mix_stream.set_sync_stream_volume(
		CALM, calm_db + linear_to_db(maxf(1.0 - _combat_mix, 0.0001))
	)
	_mix_stream.set_sync_stream_volume(
		COMBAT, combat_db + linear_to_db(maxf(_combat_mix, 0.0001))
	)
