extends Node
class_name RespawnManager

@export var spawn_delay: float = 1

func _ready() -> void:
	GameManager.player_died.connect(respawn_player)

func respawn_player(player_vars: Dictionary):
	var spawns = get_tree().get_nodes_in_group("player_spawns")
	if !spawns: return
	
	var spawn: PlayerSpawn = spawns.pick_random()
	GameManager.camera.target = spawn
	await get_tree().create_timer(spawn_delay).timeout
	spawn.spawn_player(player_vars)
