extends "res://scripts/bala.gd"

@onready var zona_explosion: Area2D = $ZonaExplosion


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("jugador"):
		return
	_explotar()


func _explotar() -> void:
	for cuerpo in zona_explosion.get_overlapping_bodies():
		if cuerpo.has_method("recibir_dano") and not cuerpo.is_in_group("jugador"):
			cuerpo.recibir_dano(dano)
	queue_free()
