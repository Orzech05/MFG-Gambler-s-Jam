extends RefCounted
class_name GestureData

var title: String
var description: String
var symbol: Resource
var gesture_check: Callable
var ability_group: Node2D

func _init(new_title: String, new_description: String, new_symbol: Resource, new_gesture_check: Callable) -> void:
	title = new_title
	description = new_description
	symbol = new_symbol
	gesture_check = new_gesture_check
