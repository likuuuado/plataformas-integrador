extends Area2D

func _ready() -> void:
	body_entered.connect(DetectarPlayer)

func DetectarPlayer(body: Node2D) -> void:
	if not body.is_in_group("Jugador"):
		return

	body.tieneLlave = true
	queue_free()
