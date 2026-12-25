class_name PlayerMoveState
extends PlayerState
## The player moves following the controls.

## Movement speed, in pixels per second.
@export_range(0.0, 500.0, 1.0, "suffix:px/s") var speed: float = 80.0
## State entered when the player stops.
@export var on_stop: State
## State entered when the player attacks.
@export var on_attack: State


func handle_input(event: InputEvent) -> void:
	if event.is_action_pressed(&"attack"):
		_transition_to(on_attack)
	if event.is_action_pressed(&"interact"):
		_player.interact()


func physics_update(_delta: float) -> void:
	var direction: Vector2 = _player.get_input_direction()
	if direction.is_zero_approx():
		_transition_to(on_stop)
		return
	_player.move(direction, speed)
