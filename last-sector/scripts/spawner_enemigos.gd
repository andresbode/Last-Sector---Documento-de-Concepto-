extends Node2D

@export var escena_enemigo: PackedScene
@export var cantidad_enemigos: int = 5

@onready var zona_spawn: Node2D = $ZonaSpawn


func _ready() -> void:
	for i in cantidad_enemigos:
		var enemigo := escena_enemigo.instantiate()
		enemigo.global_position = zona_spawn.punto_aleatorio()
		add_child(enemigo)
