extends Node

class_name Player

var fichas :Array[Ficha]= [FichaEspecial.new()]

func _init(jugador : bool) -> void:
	for f in fichas:
		if jugador:
			f.text = "O"
		else:
			f.text = "X"

func _new_instance(jugador : bool):
	return get_script().new(jugador)
