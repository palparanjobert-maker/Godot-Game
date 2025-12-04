extends Area2D



func _on_body_entered(body):
	if not self.monitoring:
		return
	self.monitoring = false
	
	print("You died!")
	Engine.time_scale = 0.5
	
	var col = body.get_node_or_null("CollisionShape2D")
	if col:
		col.queue_free()


func _on_timer_timeout():
	Engine.time_scale = 1.0
	get_tree().reload_current_scene()
