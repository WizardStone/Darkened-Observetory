extends Node

# Variables
@export var defult_flip: bool = false
var is_flipped: bool

# Signals
signal GravityWake

func _ready() -> void:
	is_flipped = defult_flip
	

func toggle_flipped() -> void:
	not is_flipped
	GravityWake.emit()

func get_direction() -> float:
	return -1.0 if is_flipped else 1.0 
