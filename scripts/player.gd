extends CharacterBody2D

const SPEED = 270.0
const JUMP_FORCE = 300.0
const GRAVITY = 900.0

var jump_height = 0.0
var jump_velocity = 0.0
var is_jumping = false

@onready var sprite = $AnimatedSprite2D

func _physics_process(delta):

	var input_dir = Vector2.ZERO

	input_dir.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	input_dir.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")

	input_dir = input_dir.normalized()

	velocity = input_dir * SPEED

	move_and_slide()

	if Input.is_key_pressed(KEY_SPACE) and jump_height <= 0:
		is_jumping = true
		jump_velocity = JUMP_FORCE

	jump_velocity -= GRAVITY * delta

	jump_height += jump_velocity * delta

	if jump_height < 0:
		jump_height = 0
		jump_velocity = 0
		is_jumping = false

	sprite.position.y = -jump_height

	handle_animation(input_dir)

func handle_animation(direction):

	if direction == Vector2.ZERO:

		if is_jumping:
			sprite.play("jump")
		else:
			sprite.play("idle")

		return

	if is_jumping:
		sprite.play("jump")
		return

	if abs(direction.x) > abs(direction.y):

		if direction.x > 0:
			sprite.flip_h = false
			sprite.play("run")
		else:
			sprite.flip_h = true
			sprite.play("run")

	else:

		if direction.y > 0:
			sprite.play("run")
		else:
			sprite.play("run")
