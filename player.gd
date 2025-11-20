class_name Player extends Node

@export var size := 2.0

func grow(multiplier := 1.01):
	size *= multiplier
	(get_parent() as CharacterBody3D).global_scale(Vector3(multiplier, multiplier, multiplier))
	print("grow!", multiplier)

func _on_button_pressed() -> void:
	grow()

func _on_area_3d_body_entered(body: Node3D) -> void:
	grow()
	body.hide()
