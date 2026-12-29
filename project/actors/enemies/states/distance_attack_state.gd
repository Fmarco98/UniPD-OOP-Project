class_name DistanceAttackState
extends EnemyState

@export var on_target_lost: State
@export var transit_after_attack: bool = true
@export var after_attack: State
@export_range(1.0, 500.0, 1.0, "suffix:px") var target_too_close_range: float = 50
@export var on_target_too_close: State
@export var spawner: Spawner
@export var attackStrategy: DistanceAttackStrategy


func _ready() -> void:
	assert(not transit_after_attack or after_attack != null, "Possibilita' di transitare verso un null state")

func physics_update(_delta: float) -> void:
	if not _enemy.has_target():
		_transition_to(on_target_lost)
		return
	
	if _enemy.global_position.distance_to(_enemy.get_target_position()) < target_too_close_range:
		_transition_to(on_target_too_close)
		return
	
	spawner.spawn(attackStrategy.perform_strategy(_enemy, _enemy.get_target_position()))
	if transit_after_attack:
		_transition_to(after_attack)
