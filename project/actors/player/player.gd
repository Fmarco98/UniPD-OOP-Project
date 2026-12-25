class_name Player
extends Actor
## Character controlled by the player.

## Direction the player is facing, used for attacks.
var facing: Vector2 = Vector2.RIGHT

@onready var _weapon: Weapon = %Weapon
@onready var _state_machine: StateMachine = %StateMachine
@onready var _interactor: Interactor = %Interactor

## Returns the movement direction requested by the player.
func get_input_direction() -> Vector2:
	return Input.get_vector(&"move_left", &"move_right", &"move_up", &"move_down")


func move(direction: Vector2, speed: float) -> void:
	super(direction, speed)
	if not direction.is_zero_approx():
		facing = direction.normalized()


## Attacks towards [member facing]; returns when the attack is over.
func attack() -> void:
	await _weapon.swing(facing)

func interact() -> void:
	_interactor.interact()

func _die() -> void:
	stop()
	_state_machine.process_mode = Node.PROCESS_MODE_DISABLED
	# A dead player is no longer perceived or hit by enemies.
	collision_layer = 0
	_sprite.rotation = PI / 2.0
