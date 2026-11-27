extends CharacterBody2D

@export var velocidad: float = 250.0
@export var vida_maxima: float = 100.0

@onready var cuerpo: Sprite2D = $Cuerpo
@onready var pivote: Node2D = $Pivote

var vida: float

func _ready() -> void: 
	vida = vida_maxima

func _physics_process(_delta: float) -> void:
	var direccion := Input.get_vector("mover_izquierda", "mover_derecha", "mover_arriba", "mover_abajo")
	velocity = direccion * velocidad

	var mouse := get_global_mouse_position()
	pivote.rotation = (mouse - pivote.global_position).angle()  
	var mira_izquierda := mouse.x < global_position.x
	cuerpo.flip_h = mira_izquierda
	pivote.scale.y = -1.0 if mira_izquierda else 1.0  

	move_and_slide()

func recibir_dano(cantidad: float) -> void:
	vida = max(vida - cantidad, 0.0) 
	print("Vida del jugador: ", vida)
	if vida == 0.0: 
		_morir()  


func _morir() -> void:  
	print("Jugador muerto")  
	set_physics_process(false)  
