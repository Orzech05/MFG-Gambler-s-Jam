extends ProgressBar

@export var tracked_signal_name: String
@export var tween_duration: float = 0.25
@export var reversed: bool = false
var tween: Tween

func _ready() -> void:
	GameManager.get(tracked_signal_name).connect(_update_bar)

func _update_bar(target_value: float, mx: float = 0) -> void:
	if mx: max_value = mx
	if reversed: target_value = mx - target_value
	
	if tween:
		tween.kill()
	
	tween = get_tree().create_tween()
	tween.set_trans(tween.TRANS_QUAD)
	tween.tween_property(self, "value", target_value, tween_duration)
