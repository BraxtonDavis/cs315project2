extends Area2D

@onready var label = $Label
var fade_speed := 1.5
var target_alpha := 0.0

func _process(delta: float) -> void:
	var current_color = label.modulate
	current_color.a = lerp(current_color.a, target_alpha, delta * fade_speed)
	label.modulate = current_color


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		target_alpha = 1.0

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		target_alpha = 0.0
