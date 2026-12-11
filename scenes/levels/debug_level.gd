extends Level
class_name DebugLevel

@export var debug_collisions: bool

func _ready() -> void:
	super._ready()
	get_tree().debug_collisions_hint = debug_collisions
