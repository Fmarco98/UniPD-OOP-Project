@abstract
class_name Interactable
extends Area2D

signal interacted(player: Player)

@onready var _label: Label = %Label

func _ready() -> void:
	_label.hide()
	area_entered.connect(_on_interactor_enter)
	area_exited.connect(_on_interactor_left)

func can_interact(_player: Player) -> bool:
	return true

func interact(player: Player) -> void:
	if can_interact(player):
		_on_interact(player)
		interacted.emit(player)

@abstract func _on_interact(player: Player) -> void

func _on_interactor_enter(_area: Area2D) -> void:
	_label.show()

func _on_interactor_left(_area: Area2D) -> void:
	_label.hide()
