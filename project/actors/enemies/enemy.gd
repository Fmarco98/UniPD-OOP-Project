class_name Enemy
extends Actor
## Generic enemy, whose behaviour is entirely defined by the states of its
## [StateMachine].
##
## Each kind of enemy is a scene inherited from [code]enemy.tscn[/code], in
## which the states are added as children of [code]StateMachine[/code] and the
## transitions are connected from the editor.

## Starting position of the enemy.
var home_position: Vector2

@onready var hitbox: Hitbox = %Hitbox

@onready var _healthBar: ProgressBar = %HealthBar
@onready var _perception: Perception = %Perception
@onready var _state_machine: StateMachine = %StateMachine
@onready var _state_label: Label = %StateLabel


func _ready() -> void:
	super()
	home_position = global_position
	_state_machine.state_changed.connect(_on_state_machine_state_changed)
	
	_healthBar.hide()
	_healthBar.max_value = health.max_health
	health.health_changed.connect(_on_health_changed)


## Whether the enemy perceives a target.
func has_target() -> bool:
	return _perception.has_target()


## Returns the global position of the perceived target.
func get_target_position() -> Vector2:
	return _perception.get_target_position()

func get_perception_range() -> float:
	return _perception.get_perception_range()

func set_perception_range(new_range: float) -> void:
	_perception.set_perception_range(new_range)

func _die() -> void:
	queue_free()


func _on_state_machine_state_changed(new_state: State) -> void:
	_state_label.text = new_state.name

func _on_health_changed(current: int, _maximum: int) -> void:
	if not _healthBar.is_visible_in_tree():
		_healthBar.show()
	
	_healthBar.value = current
