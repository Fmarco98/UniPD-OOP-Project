class_name Hurtbox
extends Area2D
## Area that receives the hits of [Hitbox] areas and passes them on to a
## [HealthComponent].
##
## After each hit the hurtbox stays invulnerable for
## [member invulnerability_time] seconds.

## Emitted when the hurtbox takes a hit.
signal hurt(damage: int, source_position: Vector2)

## Health that takes the damage.
@export var health: HealthComponent
## Duration of the invulnerability after a hit, in seconds.
@export_range(0.0, 5.0, 0.05) var invulnerability_time: float = 0.5

var _invulnerable: bool = false


## Receives a hit from [param hitbox].
func receive_hit(hitbox: Hitbox) -> void:
	if _invulnerable or health.is_dead():
		return
	health.take_damage(hitbox.damage)
	hurt.emit(hitbox.damage, hitbox.global_position)
	_invulnerable = true
	await get_tree().create_timer(invulnerability_time, false, true).timeout
	_invulnerable = false
