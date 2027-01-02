extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


const run_SPEED = 350.0
const walk_speed = 150
const JUMP_VELOCITY = -400.0

func _physics_process(delta: float) -> void:
	#animations 
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("w(jump)") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		animated_sprite_2d.play("jump")

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("a(left)", "d(right)")
	# ohhhh so ts direction gets negaitve, postive and then veloxit is depending on engative and positive ou shi
	if direction:
		if Input.is_action_pressed("shift"):
			velocity.x = direction * run_SPEED
			animated_sprite_2d.play("right_run")
			animated_sprite_2d.flip_h = direction < 0
		else:
			velocity.x = direction * walk_speed
			animated_sprite_2d.play("right_walk")
			animated_sprite_2d.flip_h = direction < 0
	else:
		velocity.x = move_toward(velocity.x, 0, walk_speed)
		animated_sprite_2d.play(" right_idle")

	move_and_slide()
