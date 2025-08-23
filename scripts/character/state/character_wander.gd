extends StateMachineState
class_name CharacterWander

var current_direction: Vector2;
@export var character_body: CharacterControl;
@export var sensor_araea: Area2D;

func _enter_tree() -> void:
	var random_rad = randf_range(0, TAU)
	current_direction = Vector2.from_angle(random_rad);
	#sensor_araea.body_entered.connect(onbody_enter);
	pass
func _physics_process(_delta: float) -> void:
	var bodies = sensor_araea.get_overlapping_bodies()
	if bodies.size() > 0:
		get_state_machine().set_pursure_state(bodies.front())
		return
	
	
	character_body.velocity = current_direction * character_body.speed;
	if character_body.move_and_slide():
		var collision = character_body.get_last_slide_collision();
		var angle = collision.get_normal().angle();
		angle += randf_range(-35,35)
		current_direction = Vector2.from_angle(angle);
		pass
	pass

func onbody_enter(body: Node2D):
	#get_state_machine().set_pursure_state(body);
	pass
