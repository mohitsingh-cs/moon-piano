extends Node3D

signal lesson_completed

const SongLibrary = preload("res://hands/songs.gd")

@export var lesson_label: Label3D
@export var completion_sound: AudioStreamPlayer

var song_name := "Mary Had a Little Lamb"
var current_step := 0

const KEY_SCENE := preload("res://hands/piano_key_c.tscn")
const NOTE_NAMES := ["C", "D", "E", "F", "G", "A", "B"]
const KEY_SPACING := 0.038
const KEY_NOTES := [
	"G3", "A3", "B3",
	"C4", "D4", "E4", "F4", "G4", "A4",
	"B4", "C5", "D5",
]

@export var note_sounds: Array[AudioStream] = []

func _ready() -> void:
	if note_sounds.size() != NOTE_NAMES.size():
		push_error("Assign seven note sounds in the WhiteKeys Inspector.")
		return

	create_white_keys()
	update_lesson_label()


func create_white_keys() -> void:
	for index in range(KEY_NOTES.size()):
		var note_name: String = KEY_NOTES[index]
		var sample_index := NOTE_NAMES.find(note_name.left(1))
		var octave := note_name.right(1).to_int()
		var key := KEY_SCENE.instantiate() as HoloButton
		key.name = "PianoKey" + note_name
		key.position.x = index * KEY_SPACING

		var label := key.get_node("NoteLabel") as Label3D
		label.text = note_name

		var player := key.get_node("AudioStreamPlayer3D") as AudioStreamPlayer3D
		player.stream = note_sounds[sample_index]
		player.pitch_scale = pow(2.0, octave - 4)
		player.connect("note_played", _on_note_played.bind(note_name, key))

		add_child(key)


func start_lesson(title: String) -> void:
	if not SongLibrary.SONGS.has(title):
		push_error("Unknown lesson: " + title)
		return

	song_name = title
	current_step = 0
	update_lesson_label()


func _on_note_played(note_name: String, key: HoloButton) -> void:
	var notes: Array = SongLibrary.SONGS[song_name]
	if current_step >= notes.size():
		return

	if note_name == notes[current_step]:
		key.show_feedback(Color(0.2, 0.85, 0.35))
		current_step += 1
		update_lesson_label()
		if current_step == notes.size():
			if completion_sound != null:
				completion_sound.play()
			lesson_completed.emit()
	else:
		key.show_feedback(Color(0.95, 0.2, 0.2))


func update_lesson_label() -> void:
	if lesson_label == null:
		return

	var notes: Array = SongLibrary.SONGS[song_name]
	if current_step >= notes.size():
		lesson_label.text = "Lesson complete!"
		return

	lesson_label.text = "%s\nPlay %s   •   %d/%d" % [
		song_name, notes[current_step], current_step + 1, notes.size()
	]
