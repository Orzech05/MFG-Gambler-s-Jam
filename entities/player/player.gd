extends Entity
class_name Player

const SPEED = 300.0
var movement_direction: Vector2 = Vector2()

func _ready() -> void:
	super._ready()
	
	GameManager.player = self

func _physics_process(delta: float) -> void:
	movement_direction.x = Input.get_axis("move_left", "move_right")
	movement_direction.y = Input.get_axis("move_up", "move_down")
	movement_direction = movement_direction.normalized()
	
	if movement_direction:
		velocity.x = movement_direction.x * SPEED
		velocity.y = movement_direction.y * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.y = move_toward(velocity.y, 0, SPEED)
	
	move_and_slide()

func _exit_tree() -> void:
	if GameManager.player == self:
		GameManager.player = null
