extends Button

@onready var video_stream_player_ajustes: VideoStreamPlayer = $"../../VideoStreamPlayerAjustes"

func _on_pressed():
	video_stream_player_ajustes.visible = true
	video_stream_player_ajustes.play()
