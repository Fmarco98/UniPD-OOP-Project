class_name RushState
extends EnemyState

@export_range(0.01, 500.0, 1.0, "suffix:px/s") var speed: float = 70

# Se 0.0 il 'on_low_health' è ignorato
@export_range(0.0, 1.0, 0.01) var low_health_percentage: float = 0.25 

@export var after_rush: State
@export var on_target_lost: State
@export var on_low_health: State

var _destination: Vector2

func _ready() -> void:
	assert(
		low_health_percentage == 0.0 or on_low_health != null,
		"Low health abilitato e 'on_low_health' = null"
	)

func enter() -> void:
	_pick_destination()


func physics_update(_delta: float) -> void:
	if _enemy.global_position.distance_to(_destination) > 2.0:
		_enemy.move(_enemy.global_position.direction_to(_destination), speed)
		
		# In caso di ostacolo
		if _enemy.get_real_velocity().length() < speed * 0.1:
			_pick_destination()
		return
	
	if not _enemy.has_target():
		_transition_to(on_target_lost)
		return
	
	if _enemy.health.get_health() < low_health_percentage * _enemy.health.max_health:
		_transition_to(on_low_health)
		return
	
	_transition_to(after_rush)

func _pick_destination() -> void:
	if not _enemy.has_target():
		_transition_to(on_target_lost)
		return
	
	_destination = _enemy.get_target_position()
