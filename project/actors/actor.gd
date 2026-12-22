@abstract
class_name Actor
extends CharacterBody2D
## Game character with health, able to move and to take hits.
##
## The scene of an actor must contain the nodes with unique names
## [code]%Sprite2D[/code], [code]%HealthComponent[/code] and
## [code]%Hurtbox[/code]. Subclasses define what happens on death by
## overriding [method _die].

## Emitted when the actor dies.
signal died

## Duration of the flash when the actor is hit, in seconds.
const HURT_FLASH_DURATION: float = 0.2

## Health of the actor.
@onready var health: HealthComponent = %HealthComponent

@onready var _sprite: Sprite2D = %Sprite2D
@onready var _hurtbox: Hurtbox = %Hurtbox


func _ready() -> void:
	health.died.connect(_on_health_died)
	_hurtbox.hurt.connect(_on_hurtbox_hurt)


## Moves the actor along [param direction] at [param speed] pixels per
## second, handling collisions.
func move(direction: Vector2, speed: float) -> void:
	velocity = direction.normalized() * speed
	if not is_zero_approx(direction.x):
		_sprite.flip_h = direction.x < 0.0
	move_and_slide()


## Stops the actor.
func stop() -> void:
	velocity = Vector2.ZERO


## Whether the actor is dead.
func is_dead() -> bool:
	return health.is_dead()


## Defines what happens when the actor dies.
@abstract func _die() -> void

## Cambia lo sprite e ritorna quello precedente
func change_sprite(sprite: Sprite2D) -> Sprite2D:
	var old_sprite: Sprite2D = _sprite
	_sprite = sprite
	
	_sprite.position = old_sprite.position
	_sprite.flip_h = old_sprite.flip_h
	_sprite.flip_v = old_sprite.flip_v
	
	remove_child(old_sprite)
	add_child(_sprite)
	
	return old_sprite

func _on_health_died() -> void:
	_die()
	died.emit()


func _on_hurtbox_hurt(_damage: int, _source_position: Vector2) -> void:
	_sprite.modulate = Color.RED
	var tween: Tween = create_tween()
	tween.tween_property(_sprite, "modulate", Color.WHITE, HURT_FLASH_DURATION)
