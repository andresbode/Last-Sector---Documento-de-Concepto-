extends Area2D

signal jugador_salio


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("jugador"):
		jugador_salio.emit()
		print("El jugador salió de la sala")
