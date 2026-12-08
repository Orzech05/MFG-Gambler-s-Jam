extends Entity
class_name Player

var movement_direction: Vector2 = Vector2()

func _ready() -> void:
	super._ready()
	
	GameManager.player = self

func _physics_process(delta: float) -> void:
	movement_direction.x = Input.get_axis("move_left", "move_right")
	movement_direction.y = Input.get_axis("move_up", "move_down")
	movement_direction = movement_direction.normalized()
	
	if movement_direction:
		velocity.x = movement_direction.x * movement_speed
		velocity.y = movement_direction.y * movement_speed
	else:
		velocity.x = move_toward(velocity.x, 0, movement_speed)
		velocity.y = move_toward(velocity.y, 0, movement_speed)
	
	move_and_slide()

func _exit_tree() -> void:
	if GameManager.player == self:
		GameManager.player = null
