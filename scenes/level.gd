extends Node2D
class_name Level

@export var wave_data: Resource
@onready var camera: Camera2D = $"Camera2D"

func _ready() -> void:
	GameManager.world = $"World"
	GameManager.enemy_container = $"World/Enemies"
	GameManager.card_picker = $"CanvasLayer/CardPicker"
	
	camera.target = GameManager.player
	
	GameManager.player_spawned.connect(_init_player)
	GameManager.wave_manager.read_wavelist(wave_data.data)
	
	GameManager.core_died.connect(func():
		camera.target = GameManager.core
	)
	
	GameManager.player.ability_manager.add_ability(Abilities.slash, Gestures.primary)

func _init_player() -> void:
	camera.target = GameManager.player
