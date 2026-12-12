extends Enemy
class_name Virus

@export var dash_attack_speed: float = 600

var attack_on_cooldown: bool = false
var attacking: bool = false
var slide_vector: Vector2

var following: bool = true

func _ready() -> void:
	super._ready()
	target = GameManager.core

func _physics_process(_delta: float) -> void:
	if !is_instance_valid(target): return
	if following:
		follow_target(target, movement_speed, minimum_follow_range, maximum_follow_range)
	
	if attacking:
		slide()
		attack_entities()
	
	move_and_slide()
	if attack_on_cooldown: return
	
	var distance = global_position.distance_to(target.global_position)
	
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i).get_collider()
		if collision == target:
			attacking = true
	
	if distance >= attack_range and !attacking:
		return
	
	attack_on_cooldown = true
	attacking = true
	following = false
	collision_layer = 0
	collision_mask = 0
	
	slide_vector = global_position.direction_to(target.global_position)*dash_attack_speed
	
	await get_tree().create_timer(attack_duration).timeout
	attacking = false
	following = true
	collision_layer = 1
	collision_mask = 1
	
	await get_tree().create_timer(attack_cooldown-attack_duration).timeout
	attack_on_cooldown = false

func slide() -> void:
	velocity = slide_vector

func attack_entities() -> void:
	for node in $DamageArea.get_overlapping_bodies():
		if node is Entity and node != self:
			node.take_damage(attack_damage)
