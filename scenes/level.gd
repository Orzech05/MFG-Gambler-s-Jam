extends Node2D
class_name Level

@onready var camera: Camera2D = $"Camera2D"

func _ready() -> void:
	GameManager.enemy_container = $"World/Enemies"
	camera.target = GameManager.player
