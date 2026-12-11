extends XRToolsPickable

@export var bullet_scene: PackedScene
@export var fire_delay: float = 0.2

@onready var muzzle: Marker3D = $Muzzle

var can_fire := true


func _ready():
	super._ready()
	press_to_hold = false
	can_ranged_grab = false

func shoot():
	if not can_fire:
		return

	can_fire = false

	var bullet = bullet_scene.instantiate()
	get_tree().current_scene.add_child(bullet)

	bullet.global_transform = muzzle.global_transform

	await get_tree().create_timer(fire_delay).timeout

	can_fire = true
	
