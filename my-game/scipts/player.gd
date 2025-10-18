extends CharacterBody2D


const SPEED = 150.0
const JUMP_VELOCITY = -290.0

@onready var animatedSpritee = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("move_left", "move_right")
	
	if direction > 0:
		animatedSpritee.flip_h = false
	elif direction < 0:
		animatedSpritee.flip_h = true
	
	if is_on_floor():
		if direction == 0:
			animatedSpritee.play("idle")
		else:
			animatedSpritee.play("run")
	else:
		animatedSpritee.play("jumping")
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
