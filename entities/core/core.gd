extends Entity
class_name Core

@export var iseconds: float = 0.5

const explosion_sound = preload("res://entities/core/core_exploding.mp3")

func _ready():
	GameManager.core = self
	super._ready()

func take_damage(amount: float):
	if _invincible: return
	_invincible = true
	
	super.take_damage(amount)
	GameManager.core_health_update.emit(health, max_health)
	
	await get_tree().create_timer(iseconds).timeout
	_invincible = false

func _death_sequence():
	$AudioStreamPlayer2D.stream = explosion_sound
	$AudioStreamPlayer2D.play()
	
	for i in range(82):
		$"Sprite2D".offset = Common.shake(float(i)/6)
		$"Sprite2D".scale.x += 0.00001*i
		$"Sprite2D".scale.y -= 0.00005*i
		await get_tree().create_timer(0.04).timeout
	
	$"ImpactParticles".emitting = true
	$"ScatterParticles".emitting = true
	$"Sprite2D".visible = false
	GameManager.camera.shake(20, 0.004)

func die():
	GameManager.core_died.emit()
	_death_sequence()
	
	await get_tree().create_timer(22).timeout
	super.die()
