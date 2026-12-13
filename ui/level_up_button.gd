extends Button

var tween: Tween
var shine: bool = false
var style: StyleBoxFlat = preload("res://ui/resources/default_style_box.tres").duplicate()

@export var tween_duration: float = 1.5

func _ready() -> void:
	GameManager.level_up_button = self
	GameManager.level_up.connect(try_shine)
	add_theme_stylebox_override("normal", style)
	add_theme_stylebox_override("hover", style)
	add_theme_stylebox_override("pressed", style)

func _on_pressed() -> void:
	GameManager.level_up_button_pressed.emit()

func try_shine(count: int) -> void:
	if count <= 0:
		if tween: tween.kill()
		shine = false
		
		tween = get_tree().create_tween()
		tween.set_trans(tween.TRANS_EXPO)
		tween.set_ease(Tween.EASE_OUT)
		tween.tween_property(style, "bg_color", Color(0.0, 0.0, 0.0, 1.0), tween_duration)
		return
	if shine: return
	shine = true
	
	while shine:
		tween = get_tree().create_tween()
		tween.set_trans(tween.TRANS_EXPO)
		tween.set_ease(Tween.EASE_OUT)
		tween.tween_property(style, "bg_color", Color(0.771, 0.551, 1.0, 1.0), tween_duration)
		
		await tween.finished
		
		tween.kill()
		tween = get_tree().create_tween()
		tween.set_trans(tween.TRANS_EXPO)
		tween.set_ease(Tween.EASE_OUT)
		tween.tween_property(style, "bg_color", Color(1.0, 0.482, 0.573, 1.0), tween_duration)
		
		await tween.finished
		tween.kill()
