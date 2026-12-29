class_name TriggerWaitState
extends MobSpawnerState

@export var on_target_percepted: State
@export var perception: Perception

func enter() -> void:
	await perception.target_acquired
	_mob_spawner.triggered.emit()
	_transition_to(on_target_percepted)

func physics_update(_delta: float) -> void:
	pass
