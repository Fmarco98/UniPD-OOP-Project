extends Node2D
## Game level: counts the remaining enemies and handles restarting.

var _enemies_left: int = 0

@onready var _enemies: Node2D = %Enemies
@onready var _hud: Hud = %Hud


func _ready() -> void:
	for enemy: Enemy in _enemies.get_children():
		enemy.died.connect(_on_enemy_died)
	_enemies_left = _enemies.get_child_count()
	_hud.set_enemies_left(_enemies_left)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed(&"restart"):
		get_tree().reload_current_scene()


func _on_enemy_died() -> void:
	_enemies_left -= 1
	_hud.set_enemies_left(_enemies_left)
	if _enemies_left == 0:
		_hud.show_victory()
