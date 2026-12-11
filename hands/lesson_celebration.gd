extends Node3D

@onready var confetti: CPUParticles3D = $Confetti
@onready var banner: Label3D = $VictoryBanner


func _ready() -> void:
	confetti.finished.connect(banner.hide)


func play() -> void:
	banner.show()
	confetti.restart()
	confetti.emitting = true
