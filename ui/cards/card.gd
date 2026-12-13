extends MarginContainer
class_name Card

@export var symbol_container: TextureRect
@export var title_container: Label
@export var description_container: Label

@export var tween_duration: float = 0.1
@export var target_rotation_range: float = 3.14/20
var tween: Tween

var upgrade: UpgradeData = null
var gesture: GestureData = null
var ability: AbilityData = null

var callback: Callable

func set_data(symbol: Resource, title = null, description = null, new_upgrade = null, new_gesture = null, new_ability = null) -> void:
	symbol_container.texture = symbol
	if title: title_container.text = title
	if description: description_container.text = description
	
	upgrade = new_upgrade
	gesture = new_gesture
	ability = new_ability

func _on_focus_entered() -> void:
	if tween: tween.kill()
	
	tween = get_tree().create_tween()
	tween.set_trans(tween.TRANS_EXPO)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "rotation", randf_range(-target_rotation_range, target_rotation_range), tween_duration)

func _on_focus_exited() -> void:
	if tween: tween.kill()
	
	tween = get_tree().create_tween()
	tween.set_trans(tween.TRANS_QUAD)
	tween.tween_property(self, "rotation", 0, tween_duration)

func _on_pressed() -> void:
	callback.call(upgrade, gesture, ability)
