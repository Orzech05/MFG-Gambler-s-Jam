extends Camera2D

@export var target: Node2D = null

@export var zoom_speed: float = 0.2
@export var min_zoom: float = 0.5
@export var max_zoom: float = 2

var target_zoom: float

func _ready() -> void:
	GameManager.camera = self

func _process(delta: float) -> void:
	if target_zoom:
		zoom.x = lerp(zoom.x, target_zoom, 1.1 - exp(-delta))
		zoom.y = lerp(zoom.y, target_zoom, 1.3 - exp(-delta))
	
	if !is_instance_valid(target):
		return
	
	global_position = target.global_position

func _input(event: InputEvent) -> void:
	var zoom_factor
	
	if (event.is_action_pressed("zoom_in")):
		zoom_factor = 1
	else: if (event.is_action_pressed("zoom_out")):
		zoom_factor = -1
	
	if zoom_factor:
		target_zoom = max(min(zoom_factor*zoom_speed*zoom.y + zoom.y, max_zoom), min_zoom)

func _exit_tree() -> void:
	if GameManager.camera == self:
		GameManager.camera = null
	
	if not is_instance_valid(target):
		return
