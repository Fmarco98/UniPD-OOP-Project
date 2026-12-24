class_name CooldownState
extends EnemyState

@export var after_cooldown: State
@export_range(0.0, 60.0, 0.1, "suffix:s") var cooldown_time: float = 0.5

func enter() -> void:
	await get_tree().create_timer(cooldown_time).timeout
	_transition_to(after_cooldown)

func physics_update(delta: float) -> void:
	pass
