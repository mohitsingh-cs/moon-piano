extends Node3D

const SONG_LIBRARY := preload("res://hands/songs.gd")
const BUTTON_SCENE := preload("res://hands/button.tscn")
const FONT := preload("res://examples_dd3d/Roboto-Bold.ttf")
const BUTTON_SIZE := Vector3(0.13, 0.012, 0.038)
const BUTTON_COLOR := Color("#233246")
const SELECTED_COLOR := Color("#176b55")

var easy_button: HoloButton
var medium_button: HoloButton
var song_buttons: Array[HoloButton] = []
var visible_songs: Array = []


func _ready() -> void:
	easy_button = _add_button("Easy", Vector3(-0.073, 0.022, -0.045))
	medium_button = _add_button("Medium", Vector3(0.073, 0.022, -0.045))
	easy_button.value_changed.connect(_on_difficulty_pressed.bind(true))
	medium_button.value_changed.connect(_on_difficulty_pressed.bind(false))

	for index in range(3):
		var button := _add_button("Song" + str(index + 1), Vector3((index - 1) * 0.145, 0, 0.015))
		button.value_changed.connect(_on_song_pressed.bind(index))
		song_buttons.append(button)

	_show_difficulty(true)


func _add_button(button_name: String, at: Vector3) -> HoloButton:
	var button := BUTTON_SCENE.instantiate() as HoloButton
	button.name = button_name
	button.position = at

	var hitbox := button.get_node("CollisionShape3D") as CollisionShape3D
	var shape := BoxShape3D.new()
	shape.size = BUTTON_SIZE
	hitbox.shape = shape

	var visual := button.get_node("MeshInstance3D") as MeshInstance3D
	var mesh := BoxMesh.new()
	mesh.size = BUTTON_SIZE
	visual.mesh = mesh

	var caption := Label3D.new()
	caption.name = "Caption"
	caption.text = button_name
	caption.font = FONT
	caption.font_size = 27
	caption.pixel_size = 0.0004
	caption.outline_size = 0
	caption.line_spacing = 0
	caption.rotation.x = -PI / 2.0
	caption.position.y = BUTTON_SIZE.y / 2.0 + 0.001
	button.add_child(caption)

	add_child(button)
	_set_button_color(button, BUTTON_COLOR)
	return button


func _set_button_color(button: HoloButton, color: Color) -> void:
	button.out_color = color
	button.show_feedback(color)


func _on_difficulty_pressed(is_pressed: bool, easy: bool) -> void:
	if is_pressed:
		_show_difficulty.call_deferred(easy)


func _show_difficulty(easy: bool) -> void:
	visible_songs = SONG_LIBRARY.EASY if easy else SONG_LIBRARY.MEDIUM
	_set_button_color(easy_button, SELECTED_COLOR if easy else BUTTON_COLOR)
	_set_button_color(medium_button, BUTTON_COLOR if easy else SELECTED_COLOR)

	for index in range(song_buttons.size()):
		var button := song_buttons[index]
		var available := index < visible_songs.size()
		button.visible = available
		button.process_mode = Node.PROCESS_MODE_INHERIT if available else Node.PROCESS_MODE_DISABLED
		if available:
			var caption := button.get_node("Caption") as Label3D
			caption.text = SONG_LIBRARY.MENU_LABELS[visible_songs[index]]


func _on_song_pressed(is_pressed: bool, index: int) -> void:
	if is_pressed and index < visible_songs.size():
		get_parent().call("start_lesson", visible_songs[index])
