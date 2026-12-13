extends Node

var player_score = 0
var opponent_score = 0

var total_played: int = 0
var total_win: int = 0
var total_loss: int= 0

const SAVE_PATH = "user://save_data.json"


func _ready():
	load_data()


func save_data():
	var data = {
		"total_played": total_played,
		"total_win": total_win,
		"total_loss": total_loss
	}

	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	file.store_string(JSON.stringify(data))


func load_data():
	if not FileAccess.file_exists(SAVE_PATH):
		return

	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	var data = JSON.parse_string(file.get_as_text())

	if data == null:
		return

	total_played = data.get("total_played", 0)
	total_win = data.get("total_win", 0)
	total_loss = data.get("total_loss", 0)
