class_name Bomb
extends Hazard

@export_range(0.01, 60.0, 0.01, "suffix: s") var fuze_timer: float = 3.0
@export_range(0.01, 1.0, 0.01, "suffix: s") var explosion_active_timer: float = 0.2

func _ready() -> void:
	_hitbox.active = false
	
	_fuze()

func _fuze() -> void:
	var tween: Tween = create_tween()
	tween.tween_property(_sprite, "modulate", Color.WHITE, fuze_timer)
	await tween.finished
	
	_hitbox.active = true
	hazard_triggered.emit(_hitbox)
	await get_tree().create_timer(explosion_active_timer).timeout
	queue_free()
