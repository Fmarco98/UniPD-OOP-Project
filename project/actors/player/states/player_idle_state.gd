class_name PlayerIdleState
extends PlayerState
## The player stands still.

## State entered when the player moves.
@export var on_move: State
## State entered when the player attacks.
@export var on_attack: State


func enter() -> void:
	_player.stop()


func handle_input(event: InputEvent) -> void:
	if event.is_action_pressed(&"attack"):
		_transition_to(on_attack)
	if event.is_action_pressed(&"interact"):
		_player.interact()


func physics_update(_delta: float) -> void:
	if not _player.get_input_direction().is_zero_approx():
		_transition_to(on_move)
