extends LightSource2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# JoyStick Compatibility Scripts

var controller: bool

func pick_input(event: InputEvent):
	if event is InputEventMouseMotion and event.relative.length_squared() > 1.0:
		controller = false
	elif event is InputEventJoypadMotion and absf(event.axis_value) > 0.2:
		controller = true

func _unhandled_input(event: InputEvent) -> void:
	pick_input(event)
	if controller:
		pass
	else:
		look_at(get_global_mouse_position())

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
