extends Entity
class_name Player

var movement_direction: Vector2 = Vector2()

@export var iseconds: float = 0.5
@export var push_force: float = 1000
@export var health_regen: float = 2
@export var health_regen_rate: float = 2

func _ready() -> void:
	super._ready()
	_bind_health_regeneration()
	
	GameManager.player = self
	GameManager.player_health_update.emit(health, max_health)
	GameManager.player_spawned.emit()

func _physics_process(_delta: float) -> void:
	movement_direction.x = Input.get_axis("move_left", "move_right")
	movement_direction.y = Input.get_axis("move_up", "move_down")
	movement_direction = movement_direction.normalized()
	
	if movement_direction:
		velocity.x = movement_direction.x * movement_speed
		velocity.y = movement_direction.y * movement_speed
	else:
		velocity.x = move_toward(velocity.x, 0, movement_speed)
		velocity.y = move_toward(velocity.y, 0, movement_speed)
	
	_push_enemies()
	move_and_slide()

func _exit_tree() -> void:
	if GameManager.player == self:
		GameManager.player = null

func _push_enemies():
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		var body = collision.get_collider()
		if body is Enemy:
			body.apply_force(collision.get_normal() * -push_force)

func take_damage(amount: float):
	if _invincible: return
	_invincible = true
	
	super.take_damage(amount)
	GameManager.player_health_update.emit(health, max_health)
	
	await get_tree().create_timer(iseconds).timeout
	_invincible = false

func _bind_health_regeneration():
	while true:
		await get_tree().create_timer(health_regen_rate).timeout
		heal(health_regen)

func heal(amount: float):
	super.heal(amount)
	GameManager.player_health_update.emit(health, max_health)

func die():
	GameManager.player_died.emit(GameManager.save_player_stats(self))
	super.die()

func _input(event: InputEvent) -> void:
	if (event.is_action_pressed("attack_primary")):
		for weapon: Weapon in $PrimaryWeapons.get_children():
			weapon.activate()
	
	if (event.is_action_pressed("attack_secondary")):
		for weapon: Weapon in $SecondaryWeapons.get_children():
			weapon.activate()
