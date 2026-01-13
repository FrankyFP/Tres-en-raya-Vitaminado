extends Button

@onready var lygus_active: AudioStreamPlayer2D = $"../../Lygus_Active"
@onready var spy_intro: AudioStreamPlayer2D = $"../../Spy_intro"
@onready var lygus_hover: AudioStreamPlayer2D = $"../../Lygus_hover"

func _on_pressed():
	GameManager.activeAbility = Habilidades.Habilidades.LYGUS_REMOVE
	lygus_active.play(0)
	spy_intro.stop()
	lygus_hover.stop()

func _process(delta : float) -> void:
	if GameManager.ronda > 1 && GameManager.activeAbility == Habilidades.Habilidades.NULL:
		if GameManager.turno == true and GameManager.visitante is PlayerLygus and (GameManager.visitante as PlayerLygus).habilidadUsada == false:
			self.visible = true
		elif GameManager.turno == false and GameManager.local is PlayerLygus and (GameManager.local as PlayerLygus).habilidadUsada == false:
			self.visible = true
		else:
			self.visible = false
	else:
		self.visible = false
