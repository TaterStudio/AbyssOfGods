extends StateMachineState
class_name CharacterPatrol

var current_direction: Vector2;
@export var character_body: CharacterControl;

func _enter_tree() -> void:
	var random_rad = randf_range(0, TAU)
	current_direction = Vector2.from_angle(random_rad);
	pass
func _process(delta: float) -> void:
	character_body.velocity = current_direction * character_body.speed;
	if character_body.move_and_slide():
		var collision = character_body.get_last_slide_collision();
		var angle = collision.get_normal().angle();
		angle += randf_range(-35,35)
		current_direction = Vector2.from_angle(angle);
		pass
	pass
