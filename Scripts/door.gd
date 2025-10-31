extends Area2D

@export var scene_to_load : String
@export var keys_needed = 1
func _ready() -> void:
	pass


func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if(GameController.keys >= keys_needed):
		get_tree().change_scene_to_file(scene_to_load)
	else:
		pass 
