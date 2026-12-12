extends RigidBody2D
class_name RigidBodyEntity

@export var max_health: float = 100.0
@export var armor: float = 50
@export var movement_speed: float = 100.0

var health: float

func _ready():
	health = max_health
	add_to_group("rigidbody_entities")

func take_damage(amount: float):
	health -= amount
	
	if health <= 0:
		die()

func die():
	queue_free()

func follow_target(target: Entity, speed: float, min_distance: float, max_distance: float):
	if !is_instance_valid(target):
		return
	
	var distance = global_position.distance_to(target.global_position)
	if distance >= max_distance or distance <= min_distance:
		return
	
	if linear_velocity.length() < movement_speed:
		apply_impulse(global_position.direction_to(target.global_position)*speed)
