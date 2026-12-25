class_name Interactor
extends Area2D

@export var player: Player

func interact() -> void:
	#La collision mask grantisce cha siano Interactable 
	for interactable: Interactable in get_overlapping_areas():
		if interactable.can_interact(player):
			interactable.interact(player)
			return
