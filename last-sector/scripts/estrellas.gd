extends Node2D

@export var cantidad: int = 80
@export var velocidad_min: float = 20.0
@export var velocidad_max: float = 80.0
@export var radio_max: float = 2.0

var posiciones: PackedVector2Array = []
var velocidades: PackedFloat32Array = []
var radios: PackedFloat32Array = []
var tamano: Vector2


func _ready() -> void:
	tamano = get_viewport_rect().size
	for i in cantidad:
		posiciones.append(Vector2(randf() * tamano.x, randf() * tamano.y))
		velocidades.append(randf_range(velocidad_min, velocidad_max))
		radios.append(randf_range(0.5, radio_max))


func _process(delta: float) -> void:
	for i in cantidad:
		posiciones[i] += Vector2(0.0, velocidades[i] * delta)
		if posiciones[i].y > tamano.y:
			posiciones[i] = Vector2(randf() * tamano.x, 0.0)
	queue_redraw()


func _draw() -> void:
	for i in cantidad:
		draw_circle(posiciones[i], radios[i], Color.WHITE)
