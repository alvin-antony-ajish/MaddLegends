extends Node2D

var enemy = [preload("res://scenes/araatuannan.tscn"),preload("res://scenes/alinjose.tscn"), preload("res://scenes/kratos.tscn")]

func _ready() -> void:
	var select_enemy = enemy.pick_random()
	var selected_enemy = select_enemy.instantiate()
	add_child(selected_enemy)
	selected_enemy.global_position = $Marker2D.global_position
	MusicManager.play_game_music()
