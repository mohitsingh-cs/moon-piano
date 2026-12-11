extends Area3D


# Called when the node enters the scene tree for the first time.
func _on_area_entered(area: Area3D) -> void:
	get_parent().remove_child(self)
	self.position = Vector3.ZERO
	area.add_child(self)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
