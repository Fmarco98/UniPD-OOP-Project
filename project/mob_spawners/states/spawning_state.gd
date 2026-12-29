class_name SpawningState
extends MobSpawnerState

@export var no_mob_to_spawn: State
@export var after_spawn: State

func enter() -> void:
	pass

func physics_update(_delta: float) -> void:
	var mob_to_spawn: int = min(_mob_spawner.get_mobs_to_spawn_numer(), _mob_spawner.spawn_set_dimentions)
	
	for i: int in range(mob_to_spawn):
		var mob: Enemy = _mob_spawner.mobs[randi_range(0, _mob_spawner.mobs.size()-1)].instantiate()
		mob.global_position = _pick_spawn_position()
		_mob_spawner.spawn(mob)
	
	if mob_to_spawn <= 0:
		_transition_to(no_mob_to_spawn)
		return
	
	_transition_to(after_spawn)

func _pick_spawn_position() -> Vector2:
	var offset: Vector2 = Vector2.from_angle(randf() * TAU) * randf() * _mob_spawner.spawn_radius
	return _mob_spawner.global_position + offset
