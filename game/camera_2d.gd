extends Camera2D

@export var target: Node2D = null

@export var zoom_speed: float = 0.2
@export var min_zoom: float = 0.5
@export var max_zoom: float = 2

var target_zoom: float
var _shake_strength: float
var _shake_decay: float = 0.05

func _ready() -> void:
	GameManager.camera = self

func _process(delta: float) -> void:
	if target_zoom:
		zoom.x = lerp(zoom.x, target_zoom, 1.1 - exp(-delta))
		zoom.y = lerp(zoom.y, target_zoom, 1.3 - exp(-delta))
	
	if !is_instance_valid(target):
		return
	
	global_position = target.global_position
	_process_shake()

func _process_shake():
	if _shake_strength < 1: 
		offset = Vector2.ZERO
		return
	
	offset = Common.shake(_shake_strength)
	_shake_strength = lerpf(_shake_strength, 0, _shake_decay)

func _input(event: InputEvent) -> void:
	var zoom_factor
	
	if (event.is_action_pressed("zoom_in")):
		zoom_factor = 1
	else: if (event.is_action_pressed("zoom_out")):
		zoom_factor = -1
	
	if zoom_factor:
		target_zoom = max(min(zoom_factor*zoom_speed*zoom.y + zoom.y, max_zoom), min_zoom)

func shake(strength: float, decay: float = 0.05) -> void:
	_shake_strength = strength
	_shake_decay = decay

func _exit_tree() -> void:
	if GameManager.camera == self:
		GameManager.camera = null
	
	if not is_instance_valid(target):
		return
