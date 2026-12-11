extends Level
class_name DebugLevel

func _ready() -> void:
	super._ready()
	get_tree().debug_collisions_hint = true
