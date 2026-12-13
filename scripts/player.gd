extends CharacterBody2D

const SPEED = 400.0
const JUMP_VELOCITY = -600.0

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		var tween = create_tween()
		if !$Sprite2D.flip_h:
			tween.tween_property($Sprite2D,"rotation", -0.5, 0.1)
			tween.tween_property($Sprite2D,"rotation", 0, 0.1)
		if $Sprite2D.flip_h:
			tween.tween_property($Sprite2D,"rotation", 0.5, 0.1)
			tween.tween_property($Sprite2D,"rotation", 0, 0.1)

	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

	if velocity.x < 0:
		$Sprite2D.flip_h = true
	elif velocity.x > 0:
		$Sprite2D.flip_h = false

	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		var body = collision.get_collider()
		if body.is_in_group("football"):
			var kick_direction = velocity.normalized()
			if kick_direction != Vector2.ZERO:
				body.kick(kick_direction)
