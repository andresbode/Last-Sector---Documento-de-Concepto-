extends Area2D

@export var escena_arma: PackedScene
@export var textura: Texture2D

@onready var sprite: Sprite2D = $Sprite2D


func _ready() -> void:
	sprite.texture = textura


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("jugador"):
		body.equipar_arma(escena_arma)
		queue_free()
