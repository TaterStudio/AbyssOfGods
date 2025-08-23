extends StateMachine
class_name CharacterStateMachine

@export var character_wander: CharacterWander
@export var character_control: CharacterControl
@export var pursure_state: CharacterPursue;
@export var attack_state: CharacterAttack;
@export var damaged_state: CharacterDamaged;

func set_pursure_state(target_node: Node2D):
	if target_node is not CharacterControl:
		push_error("非角色控制器作为目标")
		return
	character_control.set_target(target_node);
	set_current_state(pursure_state);
	pass

func set_attack_state():
	set_current_state(attack_state);
	pass

func set_damage_state(hit_normal: Vector2):
	damaged_state.knockback_dir = hit_normal;
	set_current_state(damaged_state);
	pass
	
func set_wander_state():
	set_current_state(character_wander);
	pass
