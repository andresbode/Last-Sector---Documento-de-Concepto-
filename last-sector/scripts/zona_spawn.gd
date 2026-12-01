@tool
extends Node2D

@export var area: Rect2 = Rect2(0, 0, 400, 300):
	set(valor):
		area = valor
		queue_redraw()


func _draw() -> void:
	if not Engine.is_editor_hint():
		return
	draw_rect(area, Color(1, 0, 0, 0.3))


func punto_aleatorio() -> Vector2:
	return global_position + Vector2(
		randf_range(area.position.x, area.end.x),
		randf_range(area.position.y, area.end.y)
	)
