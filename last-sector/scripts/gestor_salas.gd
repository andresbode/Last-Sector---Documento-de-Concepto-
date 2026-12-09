extends Control 

@export var salas: Array[PackedScene] = []

@onready var contenedor: Node2D = $ContenedorSala
@onready var jugador: CharacterBody2D = $Jugador
@onready var panel_mejoras: CanvasLayer = $PanelMejoras

var indice: int = 0


func _ready() -> void:
	panel_mejoras.mejora_elegida.connect(jugador.aplicar_mejora)
	_cargar_sala(indice)


func _cargar_sala(i: int) -> void:
	for hijo in contenedor.get_children():
		contenedor.remove_child(hijo)
		hijo.queue_free()
	if i > 0: 
		panel_mejoras.mostrar() 

	var sala := salas[i].instantiate()
	contenedor.add_child(sala)
	jugador.global_position = sala.get_node("PuntoEntrada").global_position

	for salida in get_tree().get_nodes_in_group("salida"):
		if sala.is_ancestor_of(salida):
			salida.jugador_salio.connect(_on_jugador_salio, CONNECT_ONE_SHOT)


func _on_jugador_salio() -> void:
	indice += 1
	if indice < salas.size():
		_cargar_sala.call_deferred(indice)
	else:
		print("Juego completado")
