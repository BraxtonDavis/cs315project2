extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		if GameController.coins_collected >= 15:
			body.JUMP_VELOCITY -= 200
			GameController.coins_collected -= 15
			GameController.coin_spent()
			$SFX/Purchase.play()
		else:
			$SFX/No_Coins.play()
