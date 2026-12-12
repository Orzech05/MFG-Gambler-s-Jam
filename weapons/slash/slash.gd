extends Weapon
class_name SlashWeapon

@export var hitbox: Area2D

func _attack(angle: float) -> void:
	hitbox.rotation = angle
	var bodies = hitbox.get_overlapping_bodies()
	
	attack_animation.play("Weapons/slash_attack")
	
	for body in bodies:
		if body is Enemy:
			body.take_damage(base_damage)
