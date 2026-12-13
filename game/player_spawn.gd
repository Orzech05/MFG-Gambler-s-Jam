extends Node2D
class_name PlayerSpawn

@onready var player_scene = load("res://entities/player/player.tscn")

func _init() -> void:
	add_to_group("player_spawns")

func _exit_tree() -> void:
	if is_in_group("player_spawns"):
		remove_from_group("player_spawns")

func spawn_player(player_stats: Dictionary = {}):
	if GameManager.player and GameManager.player.health > 0: return
	
	var player = player_scene.instantiate()
	player.global_position = global_position
	GameManager.world.add_child(player)
	GameManager.player_manager.load_player_stats(player, player_stats)
