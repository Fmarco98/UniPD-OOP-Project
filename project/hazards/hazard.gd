@abstract
class_name Hazard
extends Node2D

signal hazard_triggered(area: Area2D)

@onready var _sprite: Sprite2D = %Sprite2D
@onready var _hitbox: Hitbox = %Hitbox
