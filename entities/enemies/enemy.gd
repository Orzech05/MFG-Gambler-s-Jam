class_name Enemy
extends Entity

@export var enemy_name : String

@export var armor: float = 50
@export var damage: float = 50

func _ready() -> void:
	super._ready()
	add_to_group("enemies")
