extends Node
class_name WaveManager

const intermission_tick = 1
var halt: bool = false

func _ready() -> void:
	GameManager.core_died.connect(func():
		halt = true
	)
	
	GameManager.wave_manager = self

func read_wavelist(wavelist: Array):
	GameManager.total_waves.emit(wavelist.size())
	for i in range(wavelist.size()):
		var wavedata = wavelist[i]
		
		var ticks = wavedata["intermission"]/intermission_tick
		for tick_number in ticks:
			var tick_duration = wavedata["intermission"]/ticks
			GameManager.wave_intermission_tick.emit(tick_number, ticks)
			await get_tree().create_timer(tick_duration).timeout
		
		if halt:
			halt = false
			return
		
		spawn_wave(wavedata["wave"], i+1)
		GameManager.core.heal(GameManager.core.max_health/8*i)
	GameManager.wave_intermission_tick.emit(0, 0)

func spawn_wave(wave_data: Dictionary, wave_number: int = 0):
	var spawns = get_tree().get_nodes_in_group("enemy_spawns")
	
	for enemy in wave_data:
		for i in wave_data[enemy]:
			var spawn = spawns.pick_random();
			spawn.spawn_enemy(enemy)
	
	if wave_number != 0:
		GameManager.wave_spawned.emit(wave_number)
