extends Node2D
class_name Level

@onready var camera: Camera2D = $"Camera2D"

func _ready() -> void:
	GameManager.world = $"World"
	GameManager.enemy_container = $"World/Enemies"
	camera.target = GameManager.player
	
	GameManager.player_spawned.connect(_init_player)

func _init_player() -> void:
	camera.target = GameManager.player
