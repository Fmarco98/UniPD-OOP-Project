class_name FleeState
extends EnemyState

@export_range(0.01, 500.0, 1.0, "suffix:px/s") var speed: float = 90
@export_range(1.0, 500.0, 1.0, "suffix:px") var radius: float = 150
@export var after_flee: State
@export var on_target_lost: State

var _destination: Vector2
var _origial_hitbox_active: bool

func enter() -> void:
	_origial_hitbox_active = _enemy.hitbox.active
	_enemy.hitbox.active = false
	
	_pick_destination()

func physics_update(_delta: float) -> void:
	if _enemy.global_position.distance_to(_destination) < 2.0:
		if _enemy.has_target():
			_transition_to(after_flee)
		else:
			_transition_to(on_target_lost)
		return
	
	_enemy.move(_enemy.global_position.direction_to(_destination), speed)
	if _enemy.get_real_velocity().length() < speed * 0.1:
		_pick_destination()

func exit() -> void:
	_enemy.hitbox.active = _origial_hitbox_active

func _pick_destination() -> void:
	var offset: Vector2 = Vector2.from_angle(randf() * TAU) * randf() * radius
	_destination = _enemy.global_position + offset
