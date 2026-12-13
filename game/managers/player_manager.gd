extends Node
class_name PlayerManager

func _ready() -> void:
	GameManager.player_manager = self

func save_player_stats(player_instance: Player) -> Dictionary:
	var stats = {
		"properties": {},
		"ability_manager": null
	}
	
	var properties = stats["properties"]
	properties["i_seconds"]= player_instance.iseconds;
	properties["push_force"]= player_instance.push_force;
	properties["max_health"]= player_instance.max_health;
	properties["health"]= player_instance.max_health;
	properties["movement_speed"]= player_instance.movement_speed;
	
	stats["ability_manager"] = player_instance.ability_manager;
	stats["ability_manager"].disabled = true
	stats["ability_manager"].reparent(self)
	
	return stats

func load_player_stats(player_instance: Player, stats: Dictionary) -> void:
	var properties = stats["properties"]
	for property_name in properties:
		player_instance.set(property_name, properties[property_name])
	
	player_instance.ability_manager.queue_free()
	stats["ability_manager"].reparent(player_instance)
	stats["ability_manager"].global_position = player_instance.global_position
	stats["ability_manager"].name = "AbilityManager"
	player_instance.ability_manager = stats["ability_manager"]
	stats["ability_manager"].disabled = false
