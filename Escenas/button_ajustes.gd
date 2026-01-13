extends Button

@onready var video_stream_player_ajustes: VideoStreamPlayer = $"../../VideoStreamPlayerAjustes"
@onready var intro: AudioStreamPlayer2D = $"../../Intro"

func _on_pressed():
	intro.stop()
	video_stream_player_ajustes.visible = true
	video_stream_player_ajustes.play()
