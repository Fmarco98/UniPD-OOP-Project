class_name Hitbox
extends Area2D
## Area that deals damage to the [Hurtbox] areas it overlaps.
##
## The hurtboxes it can hit are selected only through the collision mask: for
## example the hitbox of the player's sword detects only the
## [code]enemy_hurtbox[/code] layer.

## Damage dealt by each hit.
@export_range(0, 100) var damage: int = 1
## If false, the hitbox does not hit.
@export var active: bool = true


func _physics_process(_delta: float) -> void:
	if not active:
		return
	for area: Area2D in get_overlapping_areas():
		# The collision mask guarantees that the area is a Hurtbox.
		(area as Hurtbox).receive_hit(self)
