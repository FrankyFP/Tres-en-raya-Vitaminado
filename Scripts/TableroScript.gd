extends Node

class_name Tablero
@onready var label_jugador: Label = $LabelJugador
@onready var label_victoria: Label = $LabelVictoria
@onready var button_continuar: Button = $ButtonContinuar
@onready var lygus_hover: AudioStreamPlayer2D = $Lygus_hover
@onready var spy_intro: AudioStreamPlayer2D = $Spy_intro
@onready var spy_counter: AudioStreamPlayer2D = $Spy_counter
@onready var spy_counter_video: VideoStreamPlayer = $Spy_counter_video
@onready var fondo_counter: ColorRect = $FondoCounter
@onready var lygus_active: AudioStreamPlayer2D = $Lygus_Active
@onready var lygus_active_video: VideoStreamPlayer = $Lygus_Active_Video
@onready var lygus_after_active: AudioStreamPlayer2D = $Lygus_after_active
@onready var label_victorias_local: Label = $VBoxContainerVictorias/LabelVictoriasLocal
@onready var label_victorias_visitante: Label = $VBoxContainerVictorias/LabelVictoriasVisitante
@onready var label_empates: Label = $VBoxContainerVictorias/LabelEmpates
@onready var label_ronda: Label = $VBoxContainerVictorias/LabelRonda

func buttonClick(id : Vector2) -> Ficha:
	if GameManager.activeAbility == Habilidades.Habilidades.NULL:
		return GameManager.move(id)
	else:
		return GameManager.activateAbility(id)

func updateUI():
	if GameManager.isAttacking == false && GameManager.isInAbility == false:
		if GameManager.turno == false:
			label_jugador.text = "Turno Local"
			if GameManager.local is PlayerLygus:
				lygus_hover.play()
				spy_intro.stop()
				spy_counter.stop()
				lygus_after_active.stop()
			if GameManager.local is PlayerSpy:
				if spy_counter.playing == false:
					spy_intro.play()
					lygus_hover.stop()
					lygus_after_active.stop()
				else:
					lygus_hover.stop()
					lygus_after_active.stop()
		else:
			label_jugador.text = "Turno Visitante"
			if GameManager.visitante is PlayerLygus:
				lygus_hover.play()
				spy_intro.stop()
				spy_counter.stop()
				lygus_after_active.stop()
			if GameManager.visitante is PlayerSpy:
				if spy_counter.playing == false:
					spy_intro.play()
					lygus_hover.stop()
					lygus_after_active.stop()
				else:
					lygus_hover.stop()
					lygus_after_active.stop()
	elif GameManager.isAttacking == true:
		if GameManager.isSpyCounter == true:
			spy_counter.play(0)
			spy_counter_video.visible = true
			spy_counter_video.play()
			fondo_counter.visible = true
	else:
		if GameManager.activeAbility == Habilidades.Habilidades.LYGUS_REMOVE:
			lygus_active.stop()
			lygus_active_video.visible = true
			lygus_active_video.play()
			fondo_counter.visible = true
	label_victoria.text = ""
	label_victorias_visitante.text = "Victoria Visitante: " + str(GameManager.victoriaVisitante)
	label_victorias_local.text = "Victoria Local: " + str(GameManager.victoriaLocal)
	label_empates.text = "Empates: " + str(GameManager.empate)
	label_ronda.text = "Ronda: " + str(GameManager.ronda)

	if GameManager.tableroVirtual.size() == 9 && GameManager.victory == false:
		label_victoria.text = "Empate"
		button_continuar.visible = true
		spy_intro.stop()
		lygus_hover.stop()
		lygus_after_active.stop()
		label_empates.text = "Empates: " + str(GameManager.empate)
		label_ronda.text = "Ronda: " + str(GameManager.ronda)
		GameManager.final.emit()
	elif GameManager.victory == true:
		if GameManager.turno == true:
			label_victoria.text = "Victoria del Local"
		else:
			label_victoria.text = "Victoria del Visitante"
		button_continuar.visible = true
		spy_intro.stop()
		lygus_hover.stop()
		GameManager.final.emit()

func _ready() -> void:
	GameManager.updateUI.connect(updateUI)
	updateUI()

func _on_button_continuar_pressed() -> void:
	if GameManager.victory or GameManager.tableroVirtual.size() == 9:
		GameManager.reinicioTablero()
	button_continuar.visible = false
	updateUI()
	GameManager.newRound.emit()

func _on_spy_counter_video_finished() -> void:
	spy_counter_video.visible = false
	fondo_counter.visible = false
	GameManager.isSpyCounter = false


func _on_lygus_active_video_finished() -> void:
	lygus_active_video.visible = false
	fondo_counter.visible = false
	lygus_after_active.play(0)


func _on_button_reiniciar_pressed() -> void:
	GameManager.ronda = 1
	GameManager.victoriaLocal = 0
	GameManager.victoriaVisitante = 0
	GameManager.empate = 0
	GameManager.tableroVirtual.clear() 
	GameManager.victory = false
	GameManager.turno = false # Opcional: Para asegurar que siempre empiece el local
	GameManager.activeAbility = Habilidades.Habilidades.NULL
	GameManager.newRound.emit()
	GameManager.reinicio.emit()
	updateUI()
	get_tree().change_scene_to_file("res://Escenas/Menu.tscn")
