extends Node2D
class_name JellySprite

@export var entity: Entity
@export var sprite: Sprite2D

@export var stretch_strength: float = 1.4
@export var stretch_easing: float = 1

func _process(delta: float) -> void:
	rotation = lerp_angle(rotation, entity.velocity.angle(), delta*(7.5/stretch_easing))
	sprite.rotation = -rotation
	
	var amount := clampf(entity.velocity.length() / 500.0, 0.0, 1.0)
	scale.x = lerpf(1.0, stretch_strength, amount)
