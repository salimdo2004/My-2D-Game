
extends CharacterBody2D

const SPEED = 200.0
const JUMP_VELOCITY = -480.0

@onready var sprite2d: AnimatedSprite2D = $Sprite2D

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")


func _ready():
	print(sprite2d)


func _physics_process(delta):
	# Animations
	if abs(velocity.x) > 1:
		sprite2d.animation = "running"
	else:
		sprite2d.animation = "default"

	# Gravity
	if not is_on_floor():
		velocity.y += gravity * delta
		sprite2d.animation = "jumping"

	# Jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Movement
	var direction = Input.get_axis("left", "right")

	if direction != 0:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, 12)

	move_and_slide()

	# Flip sprite
	sprite2d.flip_h = velocity.x < 0
