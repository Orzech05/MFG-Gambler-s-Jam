extends RigidBodyEntity
class_name Enemy

@export var enemy_name : String

@export var target: Entity = null
@export var attack_duration: float = 0.4
@export var attack_range: float = 100
@export var attack_damage: float = 50
@export var attack_cooldown: float = 5

@export var minimum_follow_range: float = 100
@export var maximum_follow_range: float = 1000

@export var xp: float = 10

func _ready() -> void:
	super._ready()
	add_to_group("enemies")
	GameManager.enemy_spawned.emit()

func die():
	GameManager.enemy_died.emit(xp)
	super.die()
