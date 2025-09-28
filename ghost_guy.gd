extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if (body.name == "Player"):
		queue_free()
		player.unlock_ghost()

@onready var player: CharacterBody2D = $"../Player"
