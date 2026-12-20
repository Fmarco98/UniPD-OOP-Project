class_name Weapon
extends Node2D
## Melee weapon: enables its own [Hitbox] during a swing.

## Duration of a swing, in seconds.
@export_range(0.05, 2.0, 0.05) var swing_duration: float = 0.25
## Width of a swing, in radians.
@export_range(0.0, 6.28, 0.01, "radians_as_degrees") var swing_arc: float = PI / 2.0

var _swinging: bool = false

@onready var _hitbox: Hitbox = %Hitbox


func _ready() -> void:
	hide()
	_hitbox.active = false


## Swings towards [param direction]; returns when the swing is over.
func swing(direction: Vector2) -> void:
	if _swinging:
		return
	_swinging = true
	var angle: float = direction.angle()
	show()
	_hitbox.active = true
	var tween: Tween = create_tween()
	tween.tween_property(self, "rotation", angle + swing_arc / 2.0, swing_duration) \
			.from(angle - swing_arc / 2.0)
	await tween.finished
	_hitbox.active = false
	hide()
	_swinging = false
