class_name PlayerAttackState
extends PlayerState
## The player stops and swings the weapon.

## State entered when the swing is over.
@export var on_finished: State


func enter() -> void:
	_player.stop()
	await _player.attack()
	_transition_to(on_finished)


func physics_update(_delta: float) -> void:
	pass
