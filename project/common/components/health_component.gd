class_name HealthComponent
extends Node
## Health of an actor.

## Emitted when the health changes.
signal health_changed(current: int, maximum: int)
## Emitted when the health reaches zero.
signal died

## Maximum health, which is also the starting health.
@export_range(1, 100) var max_health: int = 3

var _health: int


func _ready() -> void:
	_health = max_health


## Returns the current health.
func get_health() -> int:
	return _health


## Whether the health has run out.
func is_dead() -> bool:
	return _health <= 0


## Subtracts [param amount] health points.
func take_damage(amount: int) -> void:
	if is_dead():
		return
	_health = maxi(_health - amount, 0)
	health_changed.emit(_health, max_health)
	if is_dead():
		died.emit()


func full_heal() -> void:
	heal(max_health - _health)


## Adds [param amount] health points, without exceeding [member max_health].
func heal(amount: int) -> void:
	if is_dead():
		return
	_health = mini(_health + amount, max_health)
	health_changed.emit(_health, max_health)
