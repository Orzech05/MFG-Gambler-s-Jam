@tool
extends Node2D
class_name EnemySpawn

@export var radius: float = 100.0:
	set(value):
		radius = value
		queue_redraw()

var preview_color := Color.from_rgba8(255, 0, 0, 139)
var preview_border_color := Color.from_rgba8(255, 138, 122, 144)

func spawn_enemy(enemy_scene: PackedScene) -> void:
	var enemy = enemy_scene.instantiate()
	
	var angle = randf_range(0.0, TAU)
	var distance = radius * sqrt(randf())
	enemy.global_position = global_position + Vector2.from_angle(angle) * distance
	
	GameManager.enemy_container.add_child(enemy)

func _ready() -> void:
	add_to_group("enemy_spawns")

func _exit_tree() -> void:
	if is_in_group("enemy_spawns"):
		remove_from_group("enemy_spawns")

func _draw() -> void:
	if Engine.is_editor_hint():
		draw_circle(Vector2.ZERO, radius, preview_color);
		draw_arc(Vector2.ZERO, radius, 0, TAU, 64, preview_border_color, 10)
