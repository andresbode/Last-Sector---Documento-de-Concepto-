extends CanvasLayer

signal mejora_elegida(tipo: String)

const MEJORAS := [
	{"tipo": "velocidad", "texto": "+15 % velocidad"},
	{"tipo": "vida", "texto": "+20 vida máxima"},
	{"tipo": "defensa", "texto": "-10 % daño recibido"},
]


func _ready() -> void:
	var botones := find_children("*", "Button", true, false)
	for i in botones.size():
		botones[i].text = MEJORAS[i]["texto"]
		botones[i].pressed.connect(_on_boton_pressed.bind(MEJORAS[i]["tipo"]))
	hide()


func mostrar() -> void:
	show()
	get_tree().paused = true


func _on_boton_pressed(tipo: String) -> void:
	mejora_elegida.emit(tipo)
	hide()
	get_tree().paused = false
