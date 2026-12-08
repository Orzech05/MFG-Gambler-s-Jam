extends Enemy
class_name Virus

@export var dash_attack_speed: float = 600

var attack_on_cooldown: bool = false
var attacking: bool = false
var attack_vector: Vector2

var following: bool = true

func _ready() -> void:
	target = GameManager.player

func _physics_process(delta: float) -> void:
	if !is_instance_valid(target): return
	if following:
		follow_target(target, movement_speed, minimum_follow_range, maximum_follow_range)
	
	if attacking:
		attack()
	
	if attack_on_cooldown: return
	
	var distance = global_position.distance_to(target.global_position)
	if distance >= attack_range:
		return
	
	attack_on_cooldown = true
	attacking = true
	following = false
	collision_layer = 0
	collision_mask = 0
	
	attack_vector = global_position.direction_to(target.global_position)*dash_attack_speed
	
	await get_tree().create_timer(attack_duration).timeout
	attacking = false
	following = true
	collision_layer = 1
	collision_mask = 1
	
	await get_tree().create_timer(attack_cooldown-attack_duration).timeout
	attack_on_cooldown = false

func attack() -> void:
	velocity = attack_vector
	move_and_slide()
