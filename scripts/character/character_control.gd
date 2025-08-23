extends CharacterBody2D
class_name CharacterControl

signal on_damage(attacker: CharacterControl,damage: int,ndir: Vector2)

@export var speed = 120;
@export var pursue_speed = 240;
@export var attack_speed = 360;
@onready var target_node: CharacterControl

func set_target(node: CharacterControl):
	target_node = node;
