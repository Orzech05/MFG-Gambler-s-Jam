extends CharacterBody2D
class_name Entity

@export var max_health: float = 100.0

var health: float

func _ready():
	health = max_health
	add_to_group("entities")

func take_damage(amount: float):
	health -= amount

	if health <= 0:
		die()

func die():
	queue_free()
