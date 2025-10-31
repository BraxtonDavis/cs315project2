extends Node

var keys = 0
var lives = 3
var coins_collected = 0
var deaths = 0

signal coin_collected
signal coins_spent
signal player_died
signal life_changed

func collect_key():
	keys += 1
	
func use_key():
	if keys > 0:
		keys -= 1

func collect_coin():
	coins_collected += 1
	coin_collected.emit()
	
func coin_spent():
	coins_spent.emit()

func lose_life():
	lives -= 1
	life_changed.emit(lives)

	if lives <= 0:
		deaths += 1
		player_died.emit()
		lives = 3
		life_changed.emit(lives)
		get_tree().change_scene_to_file("res://Death Screen.tscn")
	else:
		respawn_player()


func respawn_player():
	var players = get_tree().get_nodes_in_group("player")
	if players.size() > 0:
		var player = players[0]
		player.position = Vector2(100, 100)
		player.velocity = Vector2.ZERO
		
func reset_game():
	lives = 3	
	deaths = 0
	coins_collected = 0
	keys = 0
	life_changed.emit(lives)
