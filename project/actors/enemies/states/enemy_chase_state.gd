class_name EnemyChaseState
extends EnemyState
## The enemy chases the perceived target.

## Movement speed, in pixels per second.
@export_range(0.0, 500.0, 1.0, "suffix:px/s") var speed: float = 45.0
## State entered when the enemy loses the target.
@export var on_target_lost: State

# Se 0.0 il 'on_low_health' è ignorato
@export_range(0.0, 1.0, 0.01) var low_health_percentage: float = 0.0 
@export var on_low_health: State


func _ready() -> void:
	assert(
		low_health_percentage == 0.0 or on_low_health != null,
		"Low health abilitato e 'on_low_health' = null"
	)


func exit() -> void:
	_enemy.stop()


func physics_update(_delta: float) -> void:
	if not _enemy.has_target():
		_transition_to(on_target_lost)
		return
	
	if _enemy.health.get_health() < low_health_percentage * _enemy.health.max_health:
		_transition_to(on_low_health)
		return
	
	_enemy.move(_enemy.global_position.direction_to(_enemy.get_target_position()), speed)
