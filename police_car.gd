extends Node2D

const SPEED = 70
var chase_mode: bool = false
var direction: int =1

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var raycast_right: RayCast2D = $RaycastRight
@onready var raycast_left: RayCast2D = $RaycastLeft
@onready var sfx_police: AudioStreamPlayer2D = $AudioStreamPlayer2D



func _process(_delta):
	if chase_mode:
		position.x += direction * (SPEED * 2) * _delta
		return
		
	if raycast_right.is_colliding():
		direction = -1
		animated_sprite_2d.flip_h = true
	if raycast_left.is_colliding():
		direction = 	1
		animated_sprite_2d.flip_h = false
	position.x += direction * SPEED * _delta

func _on_area_2d_3_body_entered(body: Node2D) -> void:
	print("Entered area: " + body.name)
	if body.name == "Player":
		chase_mode = true
	sfx_police.play()
	
