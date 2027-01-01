@icon("res://assets/icons/level_node_icon.png")
class_name level
extends Node2D

# Variables to export

@export_category("Level Configurations")

@export var respawn_point: Vector2

@export_group("Boundries")
@export var top_left: Vector2 = Vector2(0.0, 0.0)
@export var top_right: Vector2 = Vector2(0.0, 0.0)
@export var bottom_left: Vector2 = Vector2(0.0, 0.0)
@export var botton_right:Vector2 = Vector2(0.0, 0.0)

# Built in functions

# Proccess to run built in class functions
func _process(delta: float) -> void:
	pass

func is_off_map(node: Node2D) -> bool: 
	return false
