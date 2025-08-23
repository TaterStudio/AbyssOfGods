extends StateMachineState
class_name CharacterAttack

@export var character_control: CharacterControl
@export var attacked: bool
@export var character_state: CharacterStateMachine

func _physics_process(_delta: float) -> void:
	if !is_current_state():
		return
	var target_node = character_control.target_node;
	var dist = target_node.global_position - character_control.global_position;
	var n_dir = dist.normalized();
	if !attacked:
			character_control.velocity = character_control.attack_speed * n_dir;
			if character_control.move_and_slide():
				var collision = character_control.get_last_slide_collision();
				
				var node = collision.get_collider() as Node2D
				if node is CharacterControl:
					var enemy = node as CharacterControl;
					var damage = 10;
					enemy.on_damage.emit(character_control,damage,-collision.get_normal())
					character_control.on_damage.emit(enemy,damage/2,collision.get_normal())
func _enter_state():
	attacked = false;
func _exit_state():
	attacked = true
