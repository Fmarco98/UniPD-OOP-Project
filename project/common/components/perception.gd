class_name Perception
extends Area2D
## Detects a target within the radius of its collision shape.
##
## The bodies it can detect are selected through the collision mask: for
## example the perception of enemies detects only the [code]player[/code] layer.

## Emitted when a target enters the perception radius.
signal target_acquired
## Emitted when the target leaves the perception radius.
signal target_lost

@export var collision_shape: CollisionShape2D

var _target: Node2D

func _ready() -> void:
	#Duplicazione perchè il 'rat' effetua il resize, quindi devo essere indipendenti dalla risorsa
	if collision_shape != null and collision_shape.shape != null:
		collision_shape.shape = collision_shape.shape.duplicate()
	
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


## Whether there is a target within the perception radius.
func has_target() -> bool:
	return _target != null


## Returns the global position of the target.
func get_target_position() -> Vector2:
	assert(has_target(), "no target perceived")
	return _target.global_position

func get_perception_range() -> float:
	if collision_shape == null:
		return 0.0
	return (collision_shape.shape as CircleShape2D).radius
	
func set_perception_range(new_range: float) -> void:
	if collision_shape != null:
		(collision_shape.shape as CircleShape2D).radius = new_range


func _on_body_entered(body: Node2D) -> void:
	if _target == null:
		_target = body
		target_acquired.emit()


func _on_body_exited(body: Node2D) -> void:
	if body == _target:
		_target = null
		target_lost.emit()
