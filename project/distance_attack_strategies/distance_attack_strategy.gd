@abstract
class_name DistanceAttackStrategy
extends Node

@export var spawnableHazard: PackedScene

@abstract func perform_strategy(enemy: Enemy, target_position: Vector2) -> Hazard
