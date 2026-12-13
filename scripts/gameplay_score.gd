extends Label

var game_ended = false
func _process(_delta: float) -> void:
	if game_ended:
		Globals.save_data()
		return
	game_ended = true
	text = str(Globals.player_score)+"/"+str(Globals.opponent_score)
	
	if Globals.player_score == 10:
		Globals.total_win += 1
	elif Globals.opponent_score == 10:
		Globals.total_loss += 1
	
	if Globals.player_score == 10 or Globals.opponent_score == 10:
		Globals.total_played += 1
		await get_tree().create_timer(0.5).timeout
		get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
