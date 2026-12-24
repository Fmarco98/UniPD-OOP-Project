extends Node2D
## Game level: counts the remaining enemies and handles restarting.

var _enemies_left: int = 0:
	set(value):
		_enemies_left = value
		_hud.set_enemies_left(_enemies_left)

var _spawners_left: int = 0:
	set(value):
		_spawners_left = value
		_hud.set_spawners_left(_spawners_left)

@onready var _enemies: Node2D = %Enemies
@onready var _mob_spawners: Node2D = %MobSpawners
@onready var _hud: Hud = %Hud


func _ready() -> void:
	for enemy: Enemy in _enemies.get_children():
		enemy.died.connect(_on_enemy_died)
	for spawner: MobSpawner in _mob_spawners.get_children():
		spawner.defeated.connect(_on_spawner_defeated)
		spawner.mob_spawned.connect(_on_enemy_spawned)
	
	_enemies_left = _enemies.get_child_count()
	_spawners_left = _mob_spawners.get_child_count()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed(&"restart"):
		get_tree().reload_current_scene()

func _on_spawner_defeated() -> void:
	_spawners_left -= 1
	_check_victory()

func _on_enemy_spawned(enemy: Enemy) -> void:
	_enemies_left += 1
	enemy.died.connect(_on_enemy_died)

func _on_enemy_died() -> void:
	_enemies_left -= 1
	_check_victory()

func _check_victory() -> void:
	if _enemies_left == 0 and _spawners_left == 0:
		_hud.show_victory()
