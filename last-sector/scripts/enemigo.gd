extends CharacterBody2D

@export var amplitud: float = 4.0
@export var frecuencia: float = 2.0

@onready var cuerpo: Sprite2D = $Cuerpo

var tiempo: float = 0.0
var y_inicial: float = 0.0


func _ready() -> void:
	y_inicial = cuerpo.position.y


func _process(delta: float) -> void:
	tiempo += delta
	cuerpo.position.y = y_inicial + sin(tiempo * frecuencia) * amplitud
