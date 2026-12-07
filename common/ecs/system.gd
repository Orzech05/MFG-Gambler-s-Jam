@abstract
extends Node
class_name System

var group_name: String
var component_class_name: String

## Returns an array of arrays containing entity-component pairs that match the set group_name and component_class_name
func get_entities_with_component():
	var entities = []
	var group_entities = get_tree().get_nodes_in_group(group_name)
	
	for group_entity in group_entities:
		var component = group_entity.get_node_or_null(component_class_name)
		if !component: continue
		
		entities.append([group_entity, component])
	
	return entities

func _physics_process(delta: float) -> void:
	var entities = get_entities_with_component()
	
	for pair in entities:
		_physics_process_entity(delta, pair[0], pair[1])

@abstract
func _physics_process_entity(delta: float, entity, component) -> void
