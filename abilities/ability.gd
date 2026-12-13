@abstract
extends Node2D
class_name Ability

@export var attack_animation: AnimationPlayer
@export var base_damage: float
@export var base_cooldown: float

var _on_cooldown: bool = false

func activate() -> void:
	if _on_cooldown: return
	_on_cooldown = true
	
	_attack(get_angle_to(get_global_mouse_position()))
	
	await get_tree().create_timer(base_cooldown).timeout
	_on_cooldown = false


@abstract func _attack(angle: float) -> void
