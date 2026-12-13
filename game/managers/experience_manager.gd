extends Node
class_name ExperienceManager

var current_experience = 0
@export var experience_needed = 100

var level_ups: int = 0

var upgrade_card = preload("res://ui/cards/upgrade_card.tscn")
var gesture_card = preload("res://ui/cards/gesture_card.tscn")
var ability_card = preload("res://ui/cards/ability_card.tscn")

func _ready() -> void:
	GameManager.experience_manager = self
	GameManager.enemy_died.connect(add_experience)
	GameManager.level_up_button_pressed.connect(level_up)

func add_experience(amount: float):
	current_experience += amount
	if current_experience >= experience_needed:
		level_ups += 1
		current_experience = 0
		experience_needed = (experience_needed+100)*1.5
		GameManager.level_up.emit(level_ups)
	
	GameManager.player_xp_update.emit(current_experience, experience_needed)

func select_level_up_type() -> int:
	return randi_range(1, 3)

func reset_card_picker() -> void:
	for i in GameManager.card_picker.card_container.get_children():
		i.queue_free()

func pick_upgrade_card() -> void:
	var upgrade = Upgrades.upgrade_pool.pick_random()
	
	var card: Card = upgrade_card.instantiate()
	card.set_data(upgrade.symbol, upgrade.title, upgrade.description, upgrade)
	GameManager.card_picker.card_container.add_child(card)

func pick_ability_cards() -> void:
	var ability = Abilities.ability_pool.pick_random()
	var gesture = Gestures.gesture_pool.pick_random()
	
	var acard: Card = ability_card.instantiate()
	acard.set_data(ability.symbol, null, null, null, null, ability)
	GameManager.card_picker.card_container.add_child(acard)
	
	var gcard: Card = gesture_card.instantiate()
	gcard.set_data(ability.symbol, null, null, null, gesture)
	GameManager.card_picker.card_container.add_child(gcard)

func level_up():
	if level_ups <= 0: return
	level_ups -= 1
	GameManager.level_up.emit(level_ups)
	
	reset_card_picker()
	var type: int = select_level_up_type()
	match type:
		1:
			pick_upgrade_card()
		2:
			pick_ability_cards()
	
	
	GameManager.card_picker.visible = true
	print("hello????????????????????%$TRYWTRYTSTREYG")
	
