class_name MobSpawner
extends StaticBody2D

signal mob_spawned(mob: Enemy)
signal triggerd
signal defeated

@export var mob_to_spawn_num: int = 3
@export var spawn_set_dimentions: int = 1
@export_range(0.0, 300.0, 0.1, "suffix:s") var spawn_delay: float = 10.0
@export_range(1.0, 500.0, 1.0, "suffix:px") var spawn_radius: float = 64.0
@export var mobs: Array[PackedScene]

@onready var _spawner: Spawner = %Spawner
@onready var _perception: Perception = %Perception
@onready var _status_label: Label = %Label

const _WAIT_FOR_TRIGGERING_LABEL: String = "wait"
const _TRIGGERED_LABEL: String = "triggered"
const _DEFEATED_LABEL: String = "defeated"

var _mob_not_spawned_yet: int
var _active: bool = false
var _defeated: bool = false
var _spawn_timer: SceneTreeTimer

func _ready() -> void:
	_status_label.text = _WAIT_FOR_TRIGGERING_LABEL
	_mob_not_spawned_yet = mob_to_spawn_num
	_spawner.spawned.connect(_on_spawner_spawned)
	_perception.target_acquired.connect(_on_target_percepted)

func _physics_process(delta: float) -> void:
	if not _active or _defeated:
		return
		
	if _spawn_timer != null:
		await _spawn_timer.timeout
	
	var mob_to_spawn_now: int = spawn_set_dimentions if _mob_not_spawned_yet >= spawn_set_dimentions \
													 else _mob_not_spawned_yet
	_mob_not_spawned_yet -= mob_to_spawn_now
	
	for i in range(mob_to_spawn_now):
		var mob: Enemy = mobs[randi_range(0, mobs.size()-1)].instantiate()
		mob.global_position = _pick_spawn_position()
		_spawner.spawn(mob)
	
	if _mob_not_spawned_yet <= 0:
		_defeated = true
		_status_label.text = _DEFEATED_LABEL
		defeated.emit()
		return
	
	_spawn_timer = get_tree().create_timer(spawn_delay)

func is_triggered() -> bool:
	return _active and not _defeated

func is_defeated() -> bool:
	return _defeated

func _pick_spawn_position() -> Vector2:
	var offset: Vector2 = Vector2.from_angle(randf() * TAU) * randf() * spawn_radius
	return global_position + offset

func _on_target_percepted() -> void:
	_active = true
	_status_label.text = _TRIGGERED_LABEL
	triggerd.emit()

func _on_spawner_spawned(node: Node2D) -> void:
	mob_spawned.emit(node as Enemy)
