extends Node
class_name FollowerSystem

func _physics_process(delta: float) -> void:
	var entities = get_tree().get_nodes_in_group("entities")
	
	for entity in entities:
		var component = entity.get_node_or_null("FollowerComponent")
		if !component: continue
		
		process_entity(entity, component)

func process_entity(entity: CharacterBody2D, component: FollowerComponent) -> void:
	if !is_instance_valid(component.target):
		return
	
	var distance = entity.global_position.distance_to(component.target.global_position)
	if distance >= component.max_distance or distance <= component.min_distance:
		return
	
	entity.velocity = entity.global_position.direction_to(component.target.global_position)*component.speed
	
	entity.move_and_slide()
