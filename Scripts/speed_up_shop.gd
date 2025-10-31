extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		if GameController.coins_collected >= 10:
			body.SPEED += 200
			GameController.coins_collected -= 10
			GameController.coin_spent()
			$SFX/Purchase.play()
		else:
			$SFX/No_Coins.play()
