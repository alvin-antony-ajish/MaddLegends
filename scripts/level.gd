extends Node2D

func _on_self_post_body_shape_entered(_body_rid: RID, body: Node2D, _body_shape_index: int, _local_shape_index: int) -> void:
	if body.is_in_group("football"):
		Globals.opponent_score += 1
		get_tree().paused = true
		$GoalEffect.visible = true
		await get_tree().create_timer(1.0).timeout
		$GoalEffect.visible = false
		get_tree().paused = false
		get_tree().call_deferred("reload_current_scene")

func _on_opponent_post_body_shape_entered(_body_rid: RID, body: Node2D, _body_shape_index: int, _local_shape_index: int) -> void:
	if body.is_in_group("football"):
		Globals.player_score += 1
		get_tree().paused = true
		$GoalEffect.visible = true
		await get_tree().create_timer(1.0).timeout
		$GoalEffect.visible = false
		get_tree().paused = false
		get_tree().call_deferred("reload_current_scene")

func _on_goal_effect_visibility_changed() -> void:
	if $GoalEffect.visible:
		$"GoalEffect/AudioStreamPlayer".play(1.0)
		Input.vibrate_handheld(500)
