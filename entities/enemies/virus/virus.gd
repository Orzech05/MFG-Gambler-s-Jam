extends Enemy
class_name Virus
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var audio_stream_player_2d_2: AudioStreamPlayer2D = $AudioStreamPlayer2D2

@export var dash_attack_speed: float = 600

var attack_on_cooldown: bool = false
var attacking: bool = false

var following: bool = true

func _ready() -> void:
	super._ready()
	target = GameManager.core

func _physics_process(_delta: float) -> void:
	if !is_instance_valid(target): return
	if following:
		follow_target(target, movement_speed, minimum_follow_range, maximum_follow_range)
	
	if attacking:
		attack_entities()
		audio_stream_player_2d_2.play()
	
	if attack_on_cooldown: return
	
	var distance = global_position.distance_to(target.global_position)
	
	for collision in get_colliding_bodies():
		if collision == target:
			attacking = true
	
	if distance >= attack_range and !attacking:
		return
	
	attack_on_cooldown = true
	attacking = true
	following = false
	collision_layer = 9
	collision_mask = 0
	
	var slide_vector = global_position.direction_to(target.global_position)*dash_attack_speed
	audio_stream_player_2d.play()
	apply_impulse(slide_vector)
	
	await get_tree().create_timer(attack_duration).timeout
	attacking = false
	following = true
	collision_layer = 1
	collision_mask = 1
	
	await get_tree().create_timer(attack_cooldown-attack_duration).timeout
	attack_on_cooldown = false

func attack_entities() -> void:
	for node in $DamageArea.get_overlapping_bodies():
		if node is Entity and node != self:
			node.take_damage(attack_damage)
