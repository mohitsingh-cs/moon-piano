extends XRNode3D

var gesture:String


func _on_hand_pose_detector_pose_started(p_name: String) -> void:
	gesture = p_name
	$label.text = gesture
	if p_name == "Index Pinch":
		shoot_held_gun()


func _on_hand_pose_detector_pose_ended(p_name: String) -> void:
	gesture = ""
	$label.text = "none"
	pass # Replace with function body.

func shoot_held_gun():
	var controller_name: String
	if name == "left":
		controller_name = "left_controller"
	else:
		controller_name = "right_controller"

	var pickup = get_parent().get_node(controller_name + "/FunctionPickup")

	if pickup.picked_up_object != null:
		if pickup.picked_up_object.has_method("shoot"):
			pickup.picked_up_object.shoot()
