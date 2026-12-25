class_name HealPotion
extends Consumable

func _can_consume(player: Player) -> bool:
	return player.health.get_health() != player.health.max_health

func _on_consume(player: Player) -> void:
	player.health.full_heal()
