extends Node


func is_action_just_pressed(action: String, input_lock: bool) -> bool:
	if input_lock:
		return false
	return Input.is_action_just_pressed(action)

func get_axis(action_neg: String, action_pos: String, input_lock: bool) -> float:
	if input_lock:
		return false
	return Input.get_axis(action_neg, action_pos)
