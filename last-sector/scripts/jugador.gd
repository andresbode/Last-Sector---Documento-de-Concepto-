extends CharacterBody2D

@export var velocidad: float = 250.0
@export var vida_maxima: float = 100.0
@export var amplitud_salto: float = 6.0  
@export var frecuencia_salto: float = 12.0 

@onready var cuerpo: Sprite2D = $Cuerpo
@onready var pivote: Node2D = $Pivote

var vida: float
var tiempo_salto: float = 0.0 
var y_inicial: float = 0.0 
var arma_actual: Node2D
var mult_dano: float = 1.0 
var mult_cadencia: float = 1.0
var mult_defensa: float = 1.0 

func _ready() -> void: 
	vida = vida_maxima
	y_inicial = cuerpo.position.y 
	arma_actual = pivote.get_child(0)

func _physics_process(delta: float) -> void:
	var direccion := Input.get_vector("mover_izquierda", "mover_derecha", "mover_arriba", "mover_abajo")
	velocity = direccion * velocidad

	var mouse := get_global_mouse_position()
	pivote.rotation = (mouse - pivote.global_position).angle()  
	var mira_izquierda := mouse.x < global_position.x
	cuerpo.flip_h = mira_izquierda
	pivote.scale.y = -1.0 if mira_izquierda else 1.0  

	move_and_slide()
	
	if velocity.length() > 0.0: 
		tiempo_salto += delta  
		cuerpo.position.y = y_inicial - abs(sin(tiempo_salto * frecuencia_salto)) * amplitud_salto  # NUEVA
	else:  
		tiempo_salto = 0.0  
		cuerpo.position.y = y_inicial 

func recibir_dano(cantidad: float) -> void:
	vida = max(vida - cantidad * mult_defensa, 0.0)
	print("Vida del jugador: ", vida)
	if vida == 0.0: 
		_morir()  


func _morir() -> void:  
	print("Jugador muerto")  
	set_physics_process(false)  

func equipar_arma(escena: PackedScene) -> void:  # NUEVA
	var posicion := arma_actual.position
	arma_actual.queue_free()
	arma_actual = escena.instantiate()
	arma_actual.position = posicion
	pivote.add_child(arma_actual)

func aplicar_mejora(tipo: String) -> void:  
	match tipo:
		"velocidad":
			velocidad *= 1.15
		"vida":
			vida_maxima += 20.0
			vida += 20.0
		"dano":
			mult_dano *= 1.2
		"cadencia":
			mult_cadencia *= 1.2
		"defensa":  
			mult_defensa *= 0.9
