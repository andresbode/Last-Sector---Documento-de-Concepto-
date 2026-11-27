extends CharacterBody2D

@export var amplitud: float = 4.0
@export var frecuencia: float = 2.0
@export var velocidad: float = 80.0 
@export var vida: float = 30.0
@export var dano: float = 10.0  
@export var cooldown: float = 1.0 

@onready var cuerpo: Sprite2D = $Cuerpo

var tiempo: float = 0.0
var y_inicial: float = 0.0
var jugador: Node2D  
var tiempo_hasta_golpe: float = 0.0 

func _ready() -> void:
	y_inicial = cuerpo.position.y
	jugador = get_tree().get_first_node_in_group("jugador") 


func _process(delta: float) -> void:
	tiempo += delta
	cuerpo.position.y = y_inicial + sin(tiempo * frecuencia) * amplitud


func _physics_process(delta: float) -> void: 
	if jugador == null:
		return
	var direccion := (jugador.global_position - global_position).normalized()
	velocity = direccion * velocidad
	move_and_slide()

	tiempo_hasta_golpe -= delta 
	for i in get_slide_collision_count():  
		var choque := get_slide_collision(i) 
		var objeto := choque.get_collider()  
		if objeto.is_in_group("jugador") and tiempo_hasta_golpe <= 0.0: 
			objeto.recibir_dano(dano)  
			tiempo_hasta_golpe = cooldown  

func recibir_dano(cantidad: float) -> void: 
	vida -= cantidad
	if vida <= 0.0:
		queue_free()
