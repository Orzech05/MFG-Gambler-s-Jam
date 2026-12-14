extends Label

var total: int
var wave: int

func _ready() -> void:
	GameManager.total_waves.connect(_set_total_waves)
	GameManager.wave_spawned.connect(_set_current_wave)

func _set_total_waves(i: int):
	total = i
	_update_text()

func _set_current_wave(i: int):
	wave = i
	_update_text()

func _update_text():
	text = "Wave: " + str(wave) + "/" + str(total)
