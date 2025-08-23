extends StateMachineState
class_name CharacterPursue
@export var character_control: CharacterControl
@export var attack_distance: float

func _physics_process(_delta: float) -> void:
	var target_node = character_control.target_node;
	var dist = target_node.global_position - character_control.global_position;
	var n_dir = dist.normalized();
	character_control.velocity = character_control.pursue_speed * n_dir;
	character_control.move_and_slide();
	var distSqr = dist.length_squared();
	if distSqr <= attack_distance ** 2:
		get_state_machine().set_attack_state();
		pass
	return
