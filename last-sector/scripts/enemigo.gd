extends CharacterBody2D

signal murio

@export var amplitud: float = 4.0
@export var frecuencia: float = 2.0
@export var velocidad: float = 80.0 
@export var vida: float = 30.0
@export var dano: float = 10.0  
@export var cooldown: float = 1.0 
@export var distancia_ataque: float = 60.0 

@onready var cuerpo: Sprite2D = $Cuerpo
@onready var agente: NavigationAgent2D = $NavigationAgent2D

var tiempo: float = 0.0
var y_inicial: float = 0.0
var jugador: Node2D  
var tiempo_hasta_golpe: float = 0.0 
var muerto: bool = false

func _ready() -> void:
	y_inicial = cuerpo.position.y
	jugador = get_tree().get_first_node_in_group("jugador") 


func _process(delta: float) -> void:
	tiempo += delta
	cuerpo.position.y = y_inicial + sin(tiempo * frecuencia) * amplitud


func _physics_process(delta: float) -> void:
	if jugador == null:
		return

	tiempo_hasta_golpe -= delta
	var distancia := global_position.distance_to(jugador.global_position) 

	if distancia > distancia_ataque:  
		agente.target_position = jugador.global_position 
		var siguiente := agente.get_next_path_position()  
		var direccion := (siguiente - global_position).normalized() 
		velocity = direccion * velocidad
	else:  
		velocity = Vector2.ZERO
		if tiempo_hasta_golpe <= 0.0:
			jugador.recibir_dano(dano)
			tiempo_hasta_golpe = cooldown

	move_and_slide()

func recibir_dano(cantidad: float) -> void:
	if muerto:  
		return 
	vida -= cantidad
	if vida <= 0.0:
		muerto = true 
		murio.emit()
		queue_free()
