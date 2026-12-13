extends RefCounted
class_name AbilityData

var title: String
var description: String
var symbol: Resource
var ability: PackedScene
var ability_node: Node2D

func _init(new_title: String, new_description: String, new_symbol: Resource, new_ability: Resource) -> void:
	title = new_title
	description = new_description
	symbol = new_symbol
	ability = new_ability
