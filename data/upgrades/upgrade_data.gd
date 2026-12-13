extends RefCounted
class_name UpgradeData

var title: String
var description: String
var symbol: Resource
var callback: Callable
var required_abilities: Array

func _init(new_title: String, new_description: String, new_symbol: Resource, new_callback: Callable, new_required_abilities: Array = []) -> void:
	title = new_title
	description = new_description
	symbol = new_symbol
	callback = new_callback
	required_abilities = new_required_abilities
