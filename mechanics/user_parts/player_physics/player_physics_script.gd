extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0

# Physics Function Loop
func _physics_process(delta: float) -> void:
	# Add the gravity for advanced gravity Flip
	if not is_on_floor():
		velocity += get_gravity() * State.Gravity.get_direction() * delta
	# Sonfigure Ceiling and floor if Gravity is flipped
	if State.Gravity.is_flipped:
		up_direction = Vector2.DOWN
	else:
		up_direction = Vector2.UP
	
	
	# Handle jump.
	if Input.is_action_just_pressed("move_jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	
	move_and_slide()



# Clean Gravity handling

func flip_to_gravity():
	pass
