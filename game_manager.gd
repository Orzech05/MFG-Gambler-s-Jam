extends Node

signal core_health_update(value);
signal player_health_update(value);

var core: Core = null
var player: Player = null
var camera: Camera2D = null

var enemy_container: Node2D = null

func _ready() -> void:
	await get_tree().process_frame
	
	var virus = preload("res://entities/enemies/virus/virus.tscn")
	var spawns = get_tree().get_nodes_in_group("enemy_spawns")
	
	for spawn in spawns:
		spawn.spawn_enemy(virus)
		spawn.spawn_enemy(virus)
