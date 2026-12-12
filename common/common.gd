extends Node

func shake(strength: float) -> Vector2:
	return Vector2(randf_range(-strength, strength), randf_range(-strength, strength))

func lerp_shake(last_shake: Vector2, strength: float, weight: float) -> Vector2:
	var new_shake = Vector2()
	var random_shake = shake(strength)
	
	new_shake.x = lerpf(last_shake.x, random_shake.x, weight)
	new_shake.y = lerpf(last_shake.y, random_shake.y, weight)
	return new_shake
