extends CharacterBody2D

const SPEED = 125.0
const JUMP_VELOCITY = -300.0
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var sfx_jump: AudioStreamPlayer = $sfx_jump
@onready var sfx_running: AudioStreamPlayer = $sfx_running
@onready var sfx_fall: AudioStreamPlayer2D = $sfx_fall

func _physics_process(delta: float) -> void:
	# Apply gravity
	if not is_on_floor():
		velocity.y += gravity * delta
	else:
		if velocity.y > 0:
			velocity.y = 0

	# Jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		sfx_jump.play()

	# Horizontal movement
	var dir = Input.get_axis("left", "right")
	velocity.x = dir * SPEED

	# Flip sprite
	if dir < 0:
		animated_sprite.flip_h = true
	elif dir > 0:
		animated_sprite.flip_h = false

	# Animation
	if not is_on_floor():
		if velocity.y < 0:
			animated_sprite.play("Jump")
		else:
			animated_sprite.play("Jump")  # change to your falling animation
	else:
		if abs(velocity.x) > 0:
			animated_sprite.play("Run")
		else:
			animated_sprite.play("Idle")

	# Sound: run SFX
	if abs(velocity.x) > 0:
		if not sfx_running.playing:
			sfx_running.play()
	else:
		if sfx_running.playing:
			sfx_running.stop()

	# Move the character
	move_and_slide()


func _on_area_2d_2_body_entered(body):
	if body == self:
		sfx_fall.play()
	
