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
	GameManager.camera.shake(
		min(0.25*((max_health/health)), 10),
		0.08*(1/(max_health/health))
	)
	
	await get_tree().create_timer(iseconds).timeout
	_invincible = false

func heal(amount: float):
	super.heal(amount)
	GameManager.core_health_update.emit(health, max_health)

func _death_sequence():
	$AudioStreamPlayer2D.stream = explosion_sound
	$AudioStreamPlayer2D.play()
	
	for i in range(82):
		$"Sprite2D".offset = Common.shake(float(i)/6)
		$"Sprite2D".scale.x += 0.00001*i
		$"Sprite2D".scale.y -= 0.00005*i
		
		GameManager.camera.shake(float(i)/16, 0.08)
		await get_tree().create_timer(0.04).timeout
	
	$"ImpactParticles".emitting = true
	$"ScatterParticles".emitting = true
	$"Sprite2D".visible = false
	GameManager.camera.shake(30, 0.004)

func die():
	GameManager.core_died.emit()
	_death_sequence()
	
	await get_tree().create_timer(16).timeout
	get_tree().change_scene_to_file("res://scenes/main_menu/main_menu.tscn")
