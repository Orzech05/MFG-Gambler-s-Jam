extends Ability
class_name SlashWeapon

@export var hitbox: Area2D
@export var knockback: float = 500

func _attack(angle: float) -> void:
	hitbox.rotation = angle
	var bodies = hitbox.get_overlapping_bodies()
	
	attack_animation.play("RESET")
	attack_animation.play("Weapons/slash_attack")
	var normal = Vector2(cos(angle), sin(angle))
	
	for body in bodies:
		if body is Enemy:
			body.take_damage(base_damage)
			body.apply_impulse(normal*knockback)
