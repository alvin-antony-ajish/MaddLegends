extends RigidBody2D

@export var max_speed := 250.0

func _ready():
	add_to_group("football")


func kick(direction: Vector2, power: float = 350.0):
	if direction == Vector2.ZERO:
		return

	direction = direction.normalized()

	apply_central_impulse(direction * power)

	# Prevent the ball from becoming insanely fast
	if linear_velocity.length() > max_speed:
		linear_velocity = linear_velocity.normalized() * max_speed


func reset_ball(position_to_reset: Vector2):
	global_position = position_to_reset
	linear_velocity = Vector2.ZERO
	angular_velocity = 0.0
	sleeping = false
