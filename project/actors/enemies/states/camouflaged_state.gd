class_name CamoufalgedState
extends EnemyState

@export_range(0.1, 2.0, 0.05) var perception_range_factor: float = 1.0
@export var on_target_acquired: State

var _camouflaged_sprites: Array[Sprite2D]

var _enemy_sprite: Sprite2D
var _original_range: Vector2


func _ready() -> void:
	for node: Node in get_children():
		var sprite: Sprite2D = node as Sprite2D
		# Questa condizione non si deve mai verificare poi i figli sono Sprite2D per design
		assert(sprite != null, "Presenza di nodi non Sprite2D come figli di camouflaged")
		
		sprite.hide()
		_camouflaged_sprites.append(sprite)
	
	assert(_camouflaged_sprites.size() != 0, "Camouflage state non ha possibili Sprite2D")


func enter() -> void:
	var camo_sprite: Sprite2D = _get_random_sprite().duplicate()
	camo_sprite.show()
	_enemy_sprite = _enemy.change_sprite(camo_sprite)
	_enemy_sprite.hide()
	
	_original_range = _enemy.get_perception_range()
	_enemy.set_perception_range(_original_range * perception_range_factor)


func physics_update(_delta: float) -> void:
	if _enemy.has_target():
		_transition_to(on_target_acquired)
		return


func exit() -> void:
	_enemy_sprite.show()
	_enemy.change_sprite(_enemy_sprite).queue_free()
	_enemy.set_perception_range(_original_range)


func _get_random_sprite() -> Sprite2D:
	var random: RandomNumberGenerator = RandomNumberGenerator.new()
	
	return _camouflaged_sprites[random.randi_range(0, _camouflaged_sprites.size()-1)]
