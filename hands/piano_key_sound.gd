extends AudioStreamPlayer3D

signal note_played

const DEBOUNCE_MS := 65
var last_played_ms := -DEBOUNCE_MS

@onready var key_particles: CPUParticles3D = $"../KeyParticles"

func _ready() -> void:
	var key := get_parent() as HoloButton
	key.value_changed.connect(_on_key_touched)

func _on_key_touched(is_pressed: bool) -> void:
	if not is_pressed:
		return

	var now := Time.get_ticks_msec()
	if now - last_played_ms < DEBOUNCE_MS:
		return

	last_played_ms = now
	play()
	key_particles.restart()
	key_particles.emitting = true
	note_played.emit()
