extends RefCounted
class_name Upgrades

static var health_up = UpgradeData.new(
	"Health Up",
	"Get 10 max health",
	Symbols.health,
	func(): 
		GameManager.player.max_health += 10
);

static var speed_up = UpgradeData.new(
	"Speed Up",
	"Get 10 movement speed",
	Symbols.health,
	func(): 
		GameManager.player.movement_speed += 10
);

static var tank = UpgradeData.new(
	"Tank",
	"Gain 25 max health at the cost of your movement speed",
	Symbols.health,
	func():
		GameManager.player.max_health += 25
		GameManager.player.movement_speed -= 10
);

static var upgrade_pool: Array[UpgradeData] = [
	health_up,
	speed_up,
	tank
]
