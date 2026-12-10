extends Node2D

@export var dano: float = 10.0
@export var velocidad_bala: float = 600.0
@export var cadencia: float = 0.4
@export var escena_bala: PackedScene
@export var balas_por_disparo: int = 1 
@export var dispersion: float = 0.0

@onready var boca: Marker2D = $Boca

var tiempo_hasta_disparo: float = 0.0

func _process(delta: float) -> void:
	tiempo_hasta_disparo -= delta
	if Input.is_action_pressed("disparar") and tiempo_hasta_disparo <= 0.0:
		_disparar()
		tiempo_hasta_disparo = cadencia


func _disparar() -> void:
	var direccion_base := (get_global_mouse_position() - boca.global_position).normalized()
	for i in balas_por_disparo:  
		var bala := escena_bala.instantiate()
		bala.global_position = boca.global_position
		var desvio := randf_range(-dispersion / 2.0, dispersion / 2.0)  
		bala.direccion = direccion_base.rotated(deg_to_rad(desvio))  
		bala.dano = dano
		bala.velocidad = velocidad_bala
		get_tree().current_scene.add_child(bala)
