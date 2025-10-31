extends Area2D


func _on_body_entered(body: Node2D) -> void:
	$Key_Sound.play()
	GameController.collect_key()
	await get_tree().create_timer(0.19).timeout
	self.queue_free()
