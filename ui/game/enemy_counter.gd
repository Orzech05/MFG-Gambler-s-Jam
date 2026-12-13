extends Label

var count: int = 0

func _ready() -> void:
	GameManager.enemy_spawned.connect(_add)
	GameManager.enemy_died.connect(_sub)

func _add():
	count += 1
	_update_text()

func _sub(_xp):
	count -= 1
	_update_text()

func _update_text():
	text = "Enemies: " + str(count)
