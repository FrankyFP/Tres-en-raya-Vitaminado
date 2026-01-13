extends Node

var local : Player
var visitante : Player
#False = local / True = visitante
var turno :bool= false
var tableroVirtual : Dictionary
var victory :bool= false
signal reinicio
var ronda :int= 1
var rondaMax :int= 3
var activeAbility : Habilidades.Habilidades = Habilidades.Habilidades.NULL
var isAttacking :bool= false
var atacante :Vector2= Vector2.INF
var atacado :Vector2= Vector2.INF
var isSpyCounter :bool= false
var isInAbility :bool= false
var victoriaLocal :int= 0
var victoriaVisitante :int= 0
var empate :int= 0
signal final
signal updateUI
signal newRound
signal mandarFicha(id : Vector2, ficha : Ficha)

func move(id : Vector2) -> Ficha:
	var nombreJugador : String
	if(turno):
		nombreJugador = "Visitante"
		if visitante.fichas.size() > 0:
			tableroVirtual.set(id, visitante.fichas.pop_at(0))
		else:
			var fVisitante := Ficha.new()
			fVisitante.text = "O"
			tableroVirtual.set(id, fVisitante)
	else:
		nombreJugador = "Local"
		if local.fichas.size() > 0:
			tableroVirtual.set(id, local.fichas.pop_at(0))
		else:
			var fLocal := Ficha.new()
			fLocal.text = "X"
			tableroVirtual.set(id, fLocal)
	print("Se ha movido a está posición " + nombreJugador)
	comprobarVictoria()
	turno = !turno
	updateUI.emit()
	print(tableroVirtual.size())
	return tableroVirtual.get(id)

func activateAbility(pos : Vector2) -> Ficha:
	match activeAbility:
		Habilidades.Habilidades.LYGUS_REMOVE:
			isInAbility = true
			if turno:
				(visitante as PlayerLygus).habilidadUsada = true
				print((visitante as PlayerLygus).habilidadUsada)
			else:
				(local as PlayerLygus).habilidadUsada = true
				print((local as PlayerLygus).habilidadUsada)
			updateUI.emit()
			isInAbility = false
			activeAbility = Habilidades.Habilidades.NULL
			return null
		Habilidades.Habilidades.SPY_COUNTER:
			pass
		Habilidades.Habilidades.HIT:
			pass
	return

func comprobarVictoria():
	var lineas = [
		# Filas
		[Vector2(0,0), Vector2(1,0), Vector2(2,0)],
		[Vector2(0,1), Vector2(1,1), Vector2(2,1)],
		[Vector2(0,2), Vector2(1,2), Vector2(2,2)],

		# Columnas
		[Vector2(0,0), Vector2(0,1), Vector2(0,2)],
		[Vector2(1,0), Vector2(1,1), Vector2(1,2)],
		[Vector2(2,0), Vector2(2,1), Vector2(2,2)],

		# Diagonales
		[Vector2(0,0), Vector2(1,1), Vector2(2,2)],
		[Vector2(2,0), Vector2(1,1), Vector2(0,2)]]
		
	for linea in lineas:
		var f1 = tableroVirtual.get(linea[0])
		var f2 = tableroVirtual.get(linea[1])
		var f3 = tableroVirtual.get(linea[2])

		if f1 == null or f2 == null or f3 == null:
			continue

		if f1.text == f2.text and f2.text == f3.text:
			victory = true
			if f1.text == "X":
				print("¡Victoria del Local!")
				victoriaLocal += 1
			else:
				print("¡Victoria del Visitante!")
				victoriaVisitante += 1
			return
	if tableroVirtual.size() == 9:
		print("¡Empate!")
		empate += 1
		victory = false


func reinicioTablero():
		reinicio.emit()
		tableroVirtual.clear()
		local = local._new_instance(false)
		visitante = visitante._new_instance(true)
		victory = false
		activeAbility = Habilidades.Habilidades.NULL
		ronda += 1
		print("Empieze de la ronda " + str(ronda))

func attack(id : Vector2):
	if atacante == Vector2.INF:
		if (tableroVirtual.get(id) as Ficha).text == "X" && turno == false:
			atacante = id
		elif (tableroVirtual.get(id) as Ficha).text == "O" && turno == true:
			atacante = id
		else:
			print("Esa ficha es tuya mamawebo")
	else:
		if (tableroVirtual.get(id) as Ficha).text == "X" && turno != false:
			atacado = id
		elif (tableroVirtual.get(id) as Ficha).text == "O" && turno != true:
			atacado = id
		else:
			print("Esa ficha es tuya mamawebo")
	if atacante != Vector2.INF && atacado != Vector2.INF:
		if tableroVirtual.get(atacado) is FichaEspecial:
			if (tableroVirtual.get(atacado) as Ficha).text == "X" && local is PlayerSpy:
				isSpyCounter = true
				updateUI.emit()
				mandarFicha.emit(atacante, null)
				atacante = Vector2.INF
				atacado = Vector2.INF
				turno = !turno
			elif (tableroVirtual.get(atacado) as Ficha).text == "O" && visitante is PlayerSpy:
				isSpyCounter = true
				updateUI.emit()
				mandarFicha.emit(atacante, null)
				atacante = Vector2.INF
				atacado = Vector2.INF
				turno = !turno
			else:
				updateUI.emit()
				mandarFicha.emit(atacado, null)
				atacante = Vector2.INF
				atacado = Vector2.INF
				turno = !turno
		else:
			updateUI.emit()
			mandarFicha.emit(atacado, null)
			atacante = Vector2.INF
			atacado = Vector2.INF
			turno = !turno
	updateUI.emit()
