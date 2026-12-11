extends Entity
class_name Core

@export var iseconds: float = 0.5
var _invincible: bool = false

func _ready():
	GameManager.core = self
	super._ready()

func take_damage(amount: float):
	if _invincible: return
	_invincible = true
	
	super.take_damage(amount)
	GameManager.core_health_update.emit(health)
	
	await get_tree().create_timer(iseconds).timeout
	_invincible = false
