extends TextureRect

@export var full_heart: Texture2D = preload("res://assets/HUD/hearts/heart_full.png")
@export var half_heart: Texture2D = preload("res://assets/HUD/hearts/heart_half.png")
@export var empty_heart: Texture2D = preload("res://assets/HUD/hearts/heart_empty.png")

@export var hp_boundries: Dictionary = {
	"full": 1.0,
	"half": 0.5,
	"empty": 0.0
}

@export var defult_hp = 1.0

func set_heart(value: float):
	if value >= hp_boundries.full:
		texture = full_heart
	elif value >= hp_boundries.half:
		texture = half_heart
	elif value <= hp_boundries.empty:
		texture = empty_heart


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_heart(defult_hp)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
