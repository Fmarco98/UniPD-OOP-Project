class_name DefeatedState
extends MobSpawnerState

func enter() -> void:
	_mob_spawner.defeated.emit()

func physics_update(delta: float) -> void:
	pass
