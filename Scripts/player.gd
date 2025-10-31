extends CharacterBody2D

var SPEED = 300.0
var JUMP_VELOCITY = -400.0
func _ready() -> void:
	add_to_group("player")

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		$SFX/Jump.play()

	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	if velocity.x > 0:
		$AnimatedSprite2D.flip_h = false
	elif velocity.x < 0:
		$AnimatedSprite2D.flip_h = true

	if position.y > 2300:
		GameController.lose_life()	

	$Animator.speed = velocity.length()
	$Animator.on_ground = is_on_floor()
	
	move_and_slide()
