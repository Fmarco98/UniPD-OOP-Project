class_name Spawner
extends Node

signal spawned(node: Node2D)

func spawn(node: Node2D) -> void:
	node.top_level = true
	add_child(node)
	spawned.emit(node)
