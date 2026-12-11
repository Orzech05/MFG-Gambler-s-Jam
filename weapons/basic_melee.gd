extends Weapon
class_name BasicMelee

@export var hitbox: Area2D

func _attack(angle: float) -> void:
	hitbox.rotation = angle
	var bodies = hitbox.get_overlapping_bodies()
	
	for body in bodies:
		if body is Enemy:
			body.take_damage(base_damage)
