extends Button

func _ready() -> void:
	Globals.player_score = 0
	Globals.opponent_score = 0
func _on_pressed() -> void:
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	get_tree().change_scene_to_file("res://scenes/game_scene.tscn")
