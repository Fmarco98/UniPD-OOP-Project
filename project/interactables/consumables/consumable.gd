@abstract
class_name Consumable
extends Interactable

func can_interact(player: Player) -> bool:
	return not player.is_dead() and _can_consume(player)

func _can_consume(_player: Player) -> bool:
	return true

@abstract func _on_consume(player: Player) -> void

func _on_interact(player: Player) -> void:
	_on_consume(player)
	queue_free()
