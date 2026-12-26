class_name CamoufalgedState
extends EnemyState

@export_range(1.0, 300.0, 1.0) var perception_range: float = 20.0
@export var on_target_acquired: State

var _camouflaged_sprites: Array[Sprite2D]

var _enemy_sprite: Sprite2D = null
var _original_range: float


func _ready() -> void:
	for sprite: Sprite2D in get_children():
		sprite.hide()
		_camouflaged_sprites.append(sprite)
	
	assert(_camouflaged_sprites.size() != 0, "Camouflage state non ha possibili Sprite2D")


func enter() -> void:
	var camo_sprite: Sprite2D = _get_random_sprite().duplicate()
	camo_sprite.show()
	_enemy_sprite = _enemy.change_sprite(camo_sprite)
	_enemy_sprite.hide()
	
	_original_range = _enemy.get_perception_range()
	_enemy.set_perception_range(perception_range)


func physics_update(_delta: float) -> void:
	if _enemy.has_target():
		_transition_to(on_target_acquired)


func exit() -> void:
	_enemy_sprite.show()
	_enemy.change_sprite(_enemy_sprite).queue_free()
	_enemy_sprite = null
	_enemy.set_perception_range(_original_range)


func _get_random_sprite() -> Sprite2D:
	return _camouflaged_sprites[randi_range(0, _camouflaged_sprites.size()-1)]


func _notification(notification: int) -> void:
	# Previene il memory leak di _enemy_sprite: se il nemico è uccisono mentre camuffato lo sprite 
	# non viene ditrutto poichè non fa parte dell'albero
	if notification == NOTIFICATION_PREDELETE and _enemy_sprite != null:
		_enemy_sprite.free()
