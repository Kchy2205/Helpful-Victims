extends Area2D


@export var destination_point: Vector2 = Vector2(0, 0) # Set this in the editor

func _on_body_entered(body):
	if body.is_in_group("Player"):
		get_tree().reload_current_scene()
