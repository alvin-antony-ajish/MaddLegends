extends Control

@onready var total_played = $TotalPlayed
@onready var total_loss = $TotalLoss
@onready var total_win = $TotalWin

func _ready() -> void:
	MusicManager.stop_game_music()
func _process(_delta: float) -> void:
	total_played.text = "Total Played: "+ str(Globals.total_played)
	total_loss.text = "Total Loss: "+ str(Globals.total_loss)
	total_win.text = "Total Win: "+ str(Globals.total_win)


func _on_back_button_pressed() -> void:
	$Creators.visible = false

func _on_credits_button_pressed() -> void:
	$Creators.visible = true
