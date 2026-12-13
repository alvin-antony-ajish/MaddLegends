extends CharacterBody2D

@export var speed := 250.0
@export var jump_force := -600.0
@export var gravity := 900.0

@export var kick_power := 350.0
@export var kick_distance := 70.0
@export var kick_cooldown_time := 0.7
@export var kick_range := 80.0

@export var defense_radius := 450.0
@export var defense_distance := 120.0

@onready var ball = get_tree().get_first_node_in_group("football")
@onready var opponent_goal = get_tree().get_first_node_in_group("opponent_goal")
@onready var own_goal = get_tree().get_first_node_in_group("own_goal")

var kick_cooldown := 0.0

func _physics_process(delta):
	if velocity.x < 0:
		$Sprite2D.flip_h = true
	elif velocity.x > 0:
		$Sprite2D.flip_h = false
	if ball == null:
		return
	if opponent_goal == null:
		return
	if own_goal == null:
		return

	if not is_on_floor():
		velocity.y += gravity * delta
	else:
		velocity.y = 0

	if kick_cooldown > 0:
		kick_cooldown -= delta

	var ball_distance_from_own_goal = (
		ball.global_position.distance_to(
			own_goal.global_position
		)
	)

	if ball_distance_from_own_goal < defense_radius:
		defend_goal()
	else:
		attack()

	move_and_slide()

func attack():
	var ball_distance = global_position.distance_to(ball.global_position)

	var kick_direction = ball.global_position.direction_to(
		opponent_goal.global_position
	).normalized()

	var target_position = (
		ball.global_position
		- kick_direction * kick_distance
	)

	if ball_distance < kick_range:
		var distance_to_kick_position = global_position.distance_to(target_position)

		if distance_to_kick_position < 45:
			velocity.x = 0

			if kick_cooldown <= 0:
				kick_ball(kick_direction)
		else:
			move_toward_target(target_position)
	else:
		var horizontal_difference = ball.global_position.x - global_position.x

		if abs(horizontal_difference) > 5:
			velocity.x = sign(horizontal_difference) * speed
		else:
			velocity.x = 0

		if is_on_floor():
			if ball.global_position.y < global_position.y - 40:
				jump()

func defend_goal():
	var goal_to_ball = own_goal.global_position.direction_to(
		ball.global_position
	)

	var defend_position = (
		own_goal.global_position
		+ goal_to_ball * defense_distance
	)

	var ball_distance = global_position.distance_to(ball.global_position)

	if ball_distance < kick_range:
		velocity.x = 0

		if kick_cooldown <= 0:
			var clear_direction = own_goal.global_position.direction_to(
				ball.global_position
			)

			kick_ball(clear_direction)

		return

	move_toward_target(defend_position)

func move_toward_target(target: Vector2):
	var horizontal_difference = target.x - global_position.x

	if abs(horizontal_difference) > 5:
		velocity.x = sign(horizontal_difference) * speed
	else:
		velocity.x = 0

	if is_on_floor():
		if target.y < global_position.y - 40:
			jump()

func jump():
	velocity.y = jump_force

func kick_ball(direction: Vector2):
	var tween = create_tween()
	if !$Sprite2D.flip_h:
		tween.tween_property($Sprite2D,"rotation", -0.5, 0.1)
		tween.tween_property($Sprite2D,"rotation", 0, 0.1)
	elif $Sprite2D.flip_h:
		tween.tween_property($Sprite2D,"rotation", 0.5, 0.1)
		tween.tween_property($Sprite2D,"rotation", 0, 0.1)
	direction = direction.normalized()

	ball.kick(direction, kick_power)

	kick_cooldown = kick_cooldown_time
