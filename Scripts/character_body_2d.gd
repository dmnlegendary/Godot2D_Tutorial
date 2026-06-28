extends CharacterBody2D

@export var max_speed = 300.0
@export var acceleration = 1500.0 
@export var friction = 1500.0

func _ready() -> void:
	# 1. Get the size of the current screen/window
	var screen_size = get_viewport_rect().size
	
	# 2. Set the character's global position to exactly half of that size (the center)
	global_position = screen_size / 2.0

func _physics_process(delta):
	# 1. Get the input direction using your new WASD actions
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	# 2. Apply acceleration and friction using delta
	if direction:
		# Accelerate smoothly toward max speed
		# We multiply by delta so it takes the same amount of time regardless of frame rate
		velocity = velocity.move_toward(direction * max_speed, acceleration * delta)
	else:
		# Slide to a smooth stop
		velocity = velocity.move_toward(Vector2.ZERO, friction * delta)

	# 3. Move the character (move_and_slide internally applies delta to the position update)
	move_and_slide()
