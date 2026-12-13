extends RefCounted
class_name Gestures

static var primary = GestureData.new(
	"Primary",
	"Activated with the LMB",
	Symbols.acid,
	func(event: InputEvent):
		if event.is_action_pressed("attack_primary"): return true
		else: return false
);

static var secondary = GestureData.new(
	"Secondary",
	"Activated with the RMB",
	Symbols.acid,
	func(event: InputEvent):
		if event.is_action_pressed("attack_secondary"): return true
		else: return false
);

static var microphone = GestureData.new(
	"Microphone Input",
	"Activated when you're loud",
	Symbols.acid,
	func(_event: InputEvent):
		print("a")
);

static var key = GestureData.new(
	"Random key",
	"Activated with the following key",
	Symbols.acid,
	func(_event: InputEvent):
		print("a")
);

static var gesture_pool: Array[GestureData] = [
	primary,
	secondary,
	microphone,
	key
]
