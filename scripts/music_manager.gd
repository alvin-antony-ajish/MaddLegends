extends Node

@onready var music: AudioStreamPlayer = $Music


func play_game_music():
	if not music.playing:
		music.play()


func stop_game_music():
	music.stop()
