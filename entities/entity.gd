extends CharacterBody2D
class_name Entity

@export var max_health: float = 100.0
@export var armor: float = 50
@export var movement_speed: float = 100.0

var health: float
var _invincible: bool = false
var _dying: bool = false

func _ready():
	health = max_health
	add_to_group("entities")

func take_damage(amount: float):
	health -= amount
	
	if health <= 0 and !_dying:
		_dying = true
		die()

func heal(amount: float):
	if health >= max_health: return
	health = min(health+amount, max_health)

func die():
	queue_free()
