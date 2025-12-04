extends AnimatedSprite2D

@onready var sfx_completed: AudioStreamPlayer2D = $AudioStreamPlayer2D

func _on_area_2d_body_entered(body: Node2D) -> void:
	
	if body.is_in_group("player"):
		sfx_completed.play()
		# Option A – wait for sound to finish before changing scene:
		await sfx_completed.finished
		get_tree().change_scene_to_file("res://Scene/game_completed.tscn")
		queue_free()
