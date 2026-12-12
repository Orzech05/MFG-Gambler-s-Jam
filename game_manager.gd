extends Node

@warning_ignore_start("unused_signal")
signal player_spawned();
signal player_died(vars: Dictionary);

signal core_health_update(value);
signal player_health_update(value);
@warning_ignore_restore("unused_signal")

var world: Node2D = null
var core: Core = null
var player: Player = null
var camera: Camera2D = null

var enemy_container: Node2D = null

@onready var virus = preload("res://entities/enemies/virus/virus.tscn")

func _ready() -> void:
	await get_tree().process_frame
	
	var spawns = get_tree().get_nodes_in_group("enemy_spawns")
	
	for spawn in spawns:
		spawn.spawn_enemy(virus)
		spawn.spawn_enemy(virus)
	
	loop_spawn_enemy()

func loop_spawn_enemy():
	while true:
		var spawns = get_tree().get_nodes_in_group("enemy_spawns")
		for spawn in spawns:
			spawn.spawn_enemy(virus)
			spawn.spawn_enemy(virus)
		
		await get_tree().create_timer(10).timeout
		print(GameManager.enemy_container.get_child_count())

func save_player_stats(player_instance: Player) -> Dictionary:
	var stats = {}
	stats["i_seconds"]= player_instance.iseconds;
	stats["push_force"]= player_instance.push_force;
	stats["max_health"]= player_instance.max_health;
	stats["movement_speed"]= player_instance.movement_speed;
	
	return stats

func load_player_stats(player_instance: Player, stats: Dictionary) -> void:
	for property_name in stats:
		player_instance.set(property_name, stats[property_name])
