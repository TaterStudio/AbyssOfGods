extends StateMachineState
class_name CharacterDamaged

@export var exit_timer: Timer;
@export var invincible_timer: Timer;
@export var character_control: CharacterControl;
@export var character_state: CharacterStateMachine;
@export var is_invincible: bool = false;
@export var knockback_dir: Vector2;
@export var knockback_speed: Curve;
@export var knockback_duration: float = 0.6
@export var knockback_speed_scale = 240.0;
@onready var state_duration: float;
@onready var root_node: Node;

func _ready() -> void:
	exit_timer.wait_time = knockback_duration;
	character_control.on_damage.connect(_on_damaged)
	exit_timer.timeout.connect(_return_wander)
	invincible_timer.timeout.connect(_uninvincible);
	root_node = get_state_machine().get_node("../");
func _enter_state():
	state_duration = 0
	pass	

func _physics_process(delta: float) -> void:
	state_duration += delta;
	var progress = min(1,state_duration / knockback_duration);
	var speed = knockback_speed_scale * knockback_speed.sample(progress);
	character_control.velocity = speed * knockback_dir;
	character_control.move_and_slide();

func _uninvincible():
	is_invincible = false;
	return;

func _on_damaged(attacker: CharacterControl,damage: int,hit_normal: Vector2):
	exit_timer.start();
	character_state.set_damage_state(hit_normal);
	if !is_invincible:
		is_invincible = true;
		invincible_timer.start()
		_invoke_damage(damage);
		pass
	pass

func _return_wander():
	character_state.set_wander_state();

func _invoke_damage(damage: int):
	print(root_node.name+ "收到伤害"+str(damage));
