class_name MobSpawner
extends StaticBody2D

signal mob_spawned(mob: Enemy)
signal triggered
signal defeated

@export var mob_to_spawn_num: int = 3
@export var spawn_set_dimentions: int = 1
@export_range(0.0, 300.0, 0.1, "suffix:s") var spawn_delay: float = 10.0
@export_range(1.0, 500.0, 1.0, "suffix:px") var spawn_radius: float = 64.0
@export var mobs: Array[PackedScene]

@onready var _spawner: Spawner = %Spawner
@onready var _state_label: Label = %Label
@onready var _state_machine: StateMachine = %StateMachine
@onready var _cooldown_state: CooldownState = %Cooldown

var _mob_not_spawned_yet: int
var _triggered: bool = false
var _defeated: bool = false

func _ready() -> void:
	_mob_not_spawned_yet = mob_to_spawn_num
	_spawner.spawned.connect(_on_spawner_spawned)
	_cooldown_state.cooldown_time = spawn_delay
	
	_state_machine.state_changed.connect(_on_state_machine_state_changed)
	
	triggered.connect(_on_triggered)
	defeated.connect(_on_defeated)

func get_mobs_to_spawn_numer() -> int:
	return _mob_not_spawned_yet

func spawn(enemy: Enemy) -> void:
	_mob_not_spawned_yet -= 1
	_spawner.spawn(enemy)

func is_triggered() -> bool:
	return _triggered

func is_defeated() -> bool:
	return _defeated

func _on_state_machine_state_changed(new_state: State) -> void:
	_state_label.text = new_state.name

func _on_spawner_spawned(node: Node2D) -> void:
	mob_spawned.emit(node as Enemy)

func _on_triggered() -> void:
	_triggered = true

func _on_defeated() -> void:
	_triggered = false
	_defeated = true
