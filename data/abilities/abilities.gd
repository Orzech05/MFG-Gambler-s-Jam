extends RefCounted
class_name Abilities

static var slash = AbilityData.new(
	"Slash",
	"Slashes through enemies",
	Symbols.acid,
	preload("res://abilities/slash/slash.tscn")
);

static var acid = AbilityData.new(
	"Acid",
	"Shoots pools of acid",
	Symbols.acid,
	preload("res://abilities/slash/slash.tscn")
);

static var shockwave = AbilityData.new(
	"Shockwave",
	"Pushes enemies way",
	Symbols.shockwave,
	preload("res://abilities/slash/slash.tscn")
);

static var dash = AbilityData.new(
	"Dash",
	"Lets you dash",
	Symbols.health,
	preload("res://abilities/slash/slash.tscn")
);

static var ability_pool: Array[AbilityData] = [
	slash,
	acid,
	shockwave,
	dash
]
