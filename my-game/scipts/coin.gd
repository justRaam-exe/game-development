extends Area2D

@onready var game_managerr = %GameManager

func _on_body_entered(body: Node2D) -> void:
	game_managerr.add_point()
	queue_free()
