extends Control

var local : Player
var visitante : Player
@onready var label: Label = $VBoxContainer/Label
@onready var spy_hover: AudioStreamPlayer2D = $Spy_hover
@onready var lygus_hover: AudioStreamPlayer2D = $Lygus_hover
@onready var spy_image: TextureRect = $Spy_image
@onready var lygus_image: TextureRect = $Lygus_image
@onready var button_lygus: Button = $VBoxContainer/HBoxContainer/ButtonLygus
@onready var button_spy: Button = $VBoxContainer/HBoxContainer/ButtonSpy
@onready var button_start: Button = $VBoxContainer/ButtonStart

func _on_button_normal_pressed():
	if local == null:
		local = Player.new(false)
		label.text = "Visitante"
	else:
		visitante = Player.new(true)

func _on_button_lygus_pressed():
	if local == null:
		local = PlayerLygus.new(false)
		label.text = "Visitante"
	else:
		visitante = PlayerLygus.new(true)
		button_start.visible = true
	button_lygus.disabled = true

func _on_button_lygus_mouse_entered() -> void:
	if button_lygus.disabled == false:
		lygus_hover.play()
		lygus_image.visible = true

func _on_button_lygus_mouse_exited() -> void:
	lygus_hover.stop()
	lygus_image.visible = false

func _on_button_spy_pressed() -> void:
	if local == null:
		local = PlayerSpy.new(false)
		label.text = "Visitante"
	else:
		visitante = PlayerSpy.new(true)
		button_start.visible = true
	button_spy.disabled = true

func _on_button_spy_mouse_entered() -> void:
	if button_spy.disabled == false:
		spy_hover.play()
		spy_image.visible = true

func _on_button_spy_mouse_exited() -> void:
	spy_hover.stop()
	spy_image.visible = false

func _on_button_start_pressed() -> void:
	GameManager.local = local
	GameManager.visitante = visitante
	get_tree().change_scene_to_file("res://Escenas/Tablero.tscn")
