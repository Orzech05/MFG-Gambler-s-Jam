extends Node
class_name WaveManager

@warning_ignore_start("unused_signal")
signal wave_spawned();
@warning_ignore_restore("unused_signal")

func _ready() -> void:
	GameManager.wave_manager = self

func read_wavelist(wavelist: Array):
	for wavedata in wavelist:
		await get_tree().create_timer(wavedata["intermission"]).timeout
		spawn_wave(wavedata["wave"])

func spawn_wave(wave_data: Dictionary):
	var spawns = get_tree().get_nodes_in_group("enemy_spawns")
	
	for enemy in wave_data:
		for i in wave_data[enemy]:
			for spawn: EnemySpawn in spawns:
				spawn.spawn_enemy(enemy)
	
	wave_spawned.emit()
