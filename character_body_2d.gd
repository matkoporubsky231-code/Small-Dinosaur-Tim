extends CharacterBody2D
var double_jump = 0
var flip = 0
var SPEED = 300.0
var JUMP_VELOCITY = -600.0
var gravity = 1400
var dash = 0
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		if dash == 1:
			$AnimatedSprite2D.play("dash")
		else:
			if flip == 0:
				$AnimatedSprite2D.play("at_air")
			if double_jump == 1:
				$AnimatedSprite2D.play("at_air")
			if flip == 1:
				$AnimatedSprite2D.play("flip")
	if is_on_floor():
		$AnimatedSprite2D.play("run")
	velocity.y += gravity * delta
	if  is_on_floor():
		double_jump = 2
	if double_jump > 0:
		if Input.is_action_just_pressed("ui_accept"):
			double_jump -= 1
			velocity.y = JUMP_VELOCITY
			if double_jump == 0:
				flip = 1
	if global_position.x < 0:
		if Input.is_action_just_pressed("dash"):
			dash = 1
			velocity.x = 1000
			velocity.y -= 200
			await get_tree().create_timer(0.5).timeout
			dash = 0
	if global_position.x > -51:
		global_position.x -= 5
	if velocity.x > 0:
		velocity.x -= 10

	move_and_slide()








func _on_area_2d_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
