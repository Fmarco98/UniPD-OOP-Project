@abstract
class_name Hazard
extends Node2D

@warning_ignore("unused_signal")
signal hazard_triggered(area: Area2D)

@warning_ignore("unused_private_class_variable")
@onready var _sprite: Sprite2D = %Sprite2D

@warning_ignore("unused_private_class_variable")
@onready var _hitbox: Hitbox = %Hitbox
