extends StaticBody2D

@export var desplazamiento: float = 40.0
@export var duracion: float = 1.0

@onready var hoja_izquierda: Sprite2D = $HojaIzquierda
@onready var hoja_derecha: Sprite2D = $HojaDerecha
@onready var colision: CollisionShape2D = $CollisionShape2D


func abrir() -> void:
	colision.set_deferred("disabled", true)
	var tween := create_tween().set_parallel(true)
	tween.tween_property(hoja_izquierda, "position:x", hoja_izquierda.position.x - desplazamiento, duracion)
	tween.tween_property(hoja_derecha, "position:x", hoja_derecha.position.x + desplazamiento, duracion)
