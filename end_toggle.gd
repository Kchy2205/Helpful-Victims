extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if (body.name == "Player"):
		get_tree().change_scene_to_file("res://control.tscn")

@onready var player: CharacterBody2D = $"../Player"
