extends Node

@warning_ignore_start("unused_signal")
signal player_spawned();
signal player_died(vars: Dictionary);
signal player_health_update(current_health, max_health);
signal player_xp_update(current_xp, max_xp);

signal enemy_spawned();
signal enemy_died(xp: float);

signal core_health_update(current_health, max_health);
signal core_died();

signal wave_spawned(wave_number: int);
signal total_waves(total: int);
signal wave_intermission_tick(value: int, max_value: int);

signal level_up(count: int);
signal level_up_button_pressed();
@warning_ignore_restore("unused_signal")

var player_manager: PlayerManager = null
var wave_manager: WaveManager = null
var experience_manager: ExperienceManager = null

var world: Node2D = null
var core: Core = null
var player: Player = null
var camera: Camera2D = null
var card_picker: CardPicker = null

var level_up_button: Button = null

var enemy_container: Node2D = null

func _ready() -> void:
	await get_tree().process_frame

func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.keycode == KEY_ESCAPE: get_tree().quit()
