extends TextureButton

@export var id : Vector2
@export var tablero : Tablero
const BLANK_SPACE = preload("uid://cri0gh00uf877")

var fichaTablero : Ficha :
	set(value):
		if value == null:
			self.texture_normal = BLANK_SPACE
		else:
			if value is FichaEspecial:
				if value.text == "X":
					if GameManager.local is PlayerLygus:
						self.texture_normal = value.X_LYGUS
					if GameManager.local is PlayerSpy:
						self.texture_normal = value.X_SPY
				else:
					if GameManager.visitante is PlayerLygus:
						self.texture_normal = value.CIRCLE_LYGUS
					if GameManager.visitante is PlayerSpy:
						self.texture_normal = value.CIRCLE_SPY
			else:
				if value.text == "X":
					self.texture_normal = value.X
				else:
					self.texture_normal = value.CIRCLE
		fichaTablero = value

func _on_pressed():
	var ficha : Ficha
	if GameManager.activeAbility == Habilidades.Habilidades.NULL:
		if GameManager.isAttacking != true:
			ficha = tablero.buttonClick(id)
			if fichaTablero == null:
				fichaTablero = ficha
			else:
				pass
		else:
			GameManager.attack(id)
			pass
	else:
		ficha = GameManager.activateAbility(id)
		fichaTablero = ficha

func _on_reinicio():
	fichaTablero = null

func _on_final():
	self.disabled = true

func _on_new_round():
	self.disabled = false

func _ready() -> void:
	GameManager.reinicio.connect(_on_reinicio)
	GameManager.final.connect(_on_final)
	GameManager.newRound.connect(_on_new_round)
	GameManager.mandarFicha.connect(recibirFicha)
	self.texture_normal = BLANK_SPACE

func recibirFicha(id : Vector2, ficha : Ficha):
	if id == self.id:
		self.fichaTablero = ficha
		GameManager.isAttacking = false
