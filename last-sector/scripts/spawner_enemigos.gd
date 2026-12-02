extends Node2D

signal sala_completada

@export var enemigos: Array[PackedScene] = [] 
@export var oleadas: Array[int] = [3, 5, 8]

@onready var zona_spawn: Node2D = $ZonaSpawn

var oleada_actual: int = 0
var enemigos_vivos: int = 0


func _ready() -> void:
	_iniciar_oleada()


func _iniciar_oleada() -> void:
	var cantidad := oleadas[oleada_actual]
	enemigos_vivos = cantidad
	for i in cantidad:
		var escena: PackedScene = enemigos.pick_random() 
		var enemigo := escena.instantiate() 
		enemigo.global_position = zona_spawn.punto_aleatorio()
		enemigo.murio.connect(_on_enemigo_murio)
		add_child(enemigo)


func _on_enemigo_murio() -> void:
	enemigos_vivos -= 1
	if enemigos_vivos > 0:
		return
	oleada_actual += 1
	if oleada_actual < oleadas.size():
		_iniciar_oleada()
	else:
		sala_completada.emit()
		print("Sala completada")
