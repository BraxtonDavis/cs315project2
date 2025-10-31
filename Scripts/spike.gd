extends CharacterBody2D



func _on_hitbox_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		GameController.lose_life()
