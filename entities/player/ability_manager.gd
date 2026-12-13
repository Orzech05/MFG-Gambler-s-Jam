extends Node2D
class_name AbilityManager

var abilities: Array[AbilityData]
var _gestures: Array[GestureData]
var disabled: bool = false

func add_ability(ability_data: AbilityData, gesture_data: GestureData) -> void:
	var gesture_node = _get_gesture_node(gesture_data)
	
	abilities.push_back(ability_data)
	var ability = ability_data.ability.instantiate()
	gesture_node.add_child(ability)
	abilities[abilities.find(ability_data)].ability_node = ability
	
	print("Added " + ability_data.title + " on " + gesture_data.title)

func activate_gesture(gesture_data: GestureData) -> void:
	var has_gesture = _gestures.has(gesture_data)
	if !has_gesture: return
	
	var gesture = _gestures[_gestures.find(gesture_data)]
	for ability: Ability in gesture.ability_group.get_children():
		ability.activate()

func _get_gesture_node(gesture_data: GestureData) -> Node2D:
	var has_gesture = _gestures.has(gesture_data)
	if !has_gesture: return _add_gesture_node(gesture_data)
	var gesture: GestureData = _gestures[_gestures.find(gesture_data)]
	return gesture.ability_group

func _add_gesture_node(gesture_data: GestureData) -> Node2D:
	_gestures.push_back(gesture_data)
	var node = Node2D.new()
	node.name = gesture_data.title
	add_child(node)
	
	gesture_data.ability_group = node
	return node

func _input(event: InputEvent) -> void:
	if disabled: return
	for gesture_data in _gestures:
		var passed: bool = gesture_data.gesture_check.call(event)
		if passed:
			activate_gesture(gesture_data)
