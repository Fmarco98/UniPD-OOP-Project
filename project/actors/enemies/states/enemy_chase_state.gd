class_name EnemyChaseState
extends EnemyState
## The enemy chases the perceived target.

## Movement speed, in pixels per second.
@export_range(0.0, 500.0, 1.0, "suffix:px/s") var speed: float = 45.0
## State entered when the enemy loses the target.
@export var on_target_lost: State


func exit() -> void:
	_enemy.stop()


func physics_update(_delta: float) -> void:
	if not _enemy.has_target():
		_transition_to(on_target_lost)
		return
	_enemy.move(_enemy.global_position.direction_to(_enemy.get_target_position()), speed)
