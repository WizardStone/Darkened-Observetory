extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


# Health Script

func _on_health_changed(new_hp):
	var hearts := $MarginContainer/Panel/HeartReadout.get_children()
	for i in hearts.size():
		hearts[i].set_value(new_hp - i)
