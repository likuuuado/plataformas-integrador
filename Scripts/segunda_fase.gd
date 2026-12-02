
extends Node

@onready var segundaFase: Node2D = get_parent()

func _ready() -> void:
	DesactivarFase()

func DesactivarFase() -> void:
	segundaFase.hide()
	segundaFase.process_mode = Node.PROCESS_MODE_DISABLED
	ActualizarColisiones(segundaFase, true)

func ActivarFase() -> void:
	segundaFase.show()
	segundaFase.process_mode = Node.PROCESS_MODE_INHERIT
	ActualizarColisiones(segundaFase, false)

func ActualizarColisiones(nodo: Node, desactivar: bool) -> void:
	for hijo in nodo.get_children():
		if hijo is CollisionShape2D or hijo is CollisionPolygon2D:
			hijo.set_deferred("disabled", desactivar)

		ActualizarColisiones(hijo, desactivar)
