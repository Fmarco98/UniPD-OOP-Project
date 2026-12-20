class_name EnemyWanderState
extends EnemyState
## The enemy wanders around its starting position, pausing between one move
## and the next.

## Movement speed, in pixels per second.
@export_range(0.0, 500.0, 1.0, "suffix:px/s") var speed: float = 25.0
## Maximum distance from the starting position, in pixels.
@export_range(0.0, 500.0, 1.0, "suffix:px") var radius: float = 40.0
## Duration of the pause between two moves, in seconds.
@export_range(0.0, 10.0, 0.1, "suffix:s") var pause_time: float = 1.0
## State entered when the enemy perceives a target.
@export var on_target_acquired: State

var _destination: Vector2
var _pause_left: float = 0.0


func enter() -> void:
	_pick_destination()


func physics_update(delta: float) -> void:
	if _enemy.has_target():
		_transition_to(on_target_acquired)
		return
	if _pause_left > 0.0:
		_pause_left -= delta
		return
	if _enemy.global_position.distance_to(_destination) < 2.0:
		_rest()
		return
	_enemy.move(_enemy.global_position.direction_to(_destination), speed)
	# If an obstacle blocks the enemy, the destination is abandoned.
	if _enemy.get_real_velocity().length() < speed * 0.1:
		_rest()


func _rest() -> void:
	_enemy.stop()
	_pause_left = pause_time
	_pick_destination()


func _pick_destination() -> void:
	var offset: Vector2 = Vector2.from_angle(randf() * TAU) * randf() * radius
	_destination = _enemy.home_position + offset
