extends System
class_name FollowerSystem

func _init() -> void:
	group_name = "entities"
	component_class_name = "FollowerComponent"

func _physics_process_entity(delta: float, entity: CharacterBody2D, component: FollowerComponent) -> void:
	if !is_instance_valid(component.target):
		return
	
	var distance = entity.global_position.distance_to(component.target.global_position)
	if distance >= component.max_distance or distance <= component.min_distance:
		return
	
	entity.velocity = entity.global_position.direction_to(component.target.global_position)*component.speed
	
	entity.move_and_slide()
