class_name BombOnPlayerAttackStrategy
extends DistanceAttackStrategy

func perform_strategy(_enemy: Enemy, target_position: Vector2) -> Hazard:
	var bomb: Bomb = spawnableHazard.instantiate()
	bomb.global_position = target_position
	return bomb
