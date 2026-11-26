extends CharacterBody2D

@export var amplitud: float = 4.0
@export var frecuencia: float = 2.0
@export var velocidad: float = 80.0 
@export var vida: float = 30.0

@onready var cuerpo: Sprite2D = $Cuerpo

var tiempo: float = 0.0
var y_inicial: float = 0.0
var jugador: Node2D  


func _ready() -> void:
	y_inicial = cuerpo.position.y
	jugador = get_tree().get_first_node_in_group("jugador") 


func _process(delta: float) -> void:
	tiempo += delta
	cuerpo.position.y = y_inicial + sin(tiempo * frecuencia) * amplitud


func _physics_process(_delta: float) -> void:  
	if jugador == null:
		return
	var direccion := (jugador.global_position - global_position).normalized()
	velocity = direccion * velocidad
	move_and_slide()

func recibir_dano(cantidad: float) -> void: 
	vida -= cantidad
	if vida <= 0.0:
		queue_free()
