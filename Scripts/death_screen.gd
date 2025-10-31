extends Control

func _ready() -> void:
	$Death_Count.text = str(GameController.deaths)

func _on_play_again_pressed() -> void:
	get_tree().change_scene_to_file("res://LevelOne.tscn")

func _on_quit_pressed() -> void:
	get_tree().change_scene_to_file("res://main_menu.tscn")
