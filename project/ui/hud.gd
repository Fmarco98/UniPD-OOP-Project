class_name Hud
extends CanvasLayer
## Game interface: the player's health, the remaining enemies and the
## outcome of the match.

## Player whose health is shown.
@export var player: Player

@onready var _health_bar: ProgressBar = %HealthBar
@onready var _spawners_label: Label = %SpawnersLabel
@onready var _enemies_label: Label = %EnemiesLabel
@onready var _message_label: Label = %MessageLabel

func _ready() -> void:
	_message_label.hide()
	player.health.health_changed.connect(_on_player_health_changed)
	player.died.connect(_on_player_died)
	_on_player_health_changed(player.health.get_health(), player.health.max_health)


## Shows the number of remaining enemies.
func set_enemies_left(count: int) -> void:
	_enemies_label.text = "Enemies: %d" % count

func set_spawners_left(count: int) -> void:
	_spawners_label.text = "Spawners: %d" % count

## Shows the victory message.
func show_victory() -> void:
	_show_message("Victory!\nPress R to restart")


func _show_message(text: String) -> void:
	_message_label.text = text
	_message_label.show()


func _on_player_health_changed(current: int, maximum: int) -> void:
	_health_bar.value = current
	_health_bar.max_value = maximum


func _on_player_died() -> void:
	_show_message("You have been defeated\nPress R to restart")
