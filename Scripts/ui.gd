extends CanvasLayer

func _ready() -> void:
	GameController.coin_collected.connect(_on_coin_collected)
	GameController.life_changed.connect(_on_life_changed)
	GameController.coins_spent.connect(_on_coins_spent)
	$txtCoins.text = str(GameController.coins_collected)
	$txtLives.text = str(GameController.lives)

func _on_coin_collected():
	$txtCoins.text = str(GameController.coins_collected)

func _on_coins_spent():
	$txtCoins.text = str(GameController.coins_collected)

func _on_life_changed(new_lives: int):
	$txtLives.text = str(new_lives)
	$txtLives.text = str(GameController.lives)
	
