extends Node2D

@onready var animacion: AnimatedSprite2D = get_parent()
@onready var jugador: CharacterBody2D = animacion.get_parent()
@onready var controladorMovimiento = jugador.get_node("ControladorMovimiento")

func _ready() -> void:
	animacion.animation_finished.connect(AlTerminarAnimacion)

func Morir() -> void:
	animacion.play("Morir")

func AlTerminarAnimacion() -> void:
	if animacion.animation == "Morir":
		print("ff")
		BusSeñales.AnimacionMuerteTerminada.emit()

func ActualizarAnimacion() -> void:
	animacion.flip_h = controladorMovimiento.direccion < 0
	var esp = "Espada" if jugador.tieneEspada else ""

	if not jugador.is_on_floor():
		if jugador.velocity.y < 0:
			animacion.play("Saltar" + esp)


	elif absf(jugador.velocity.x) > 1.0:
		animacion.play("Caminar" + esp)

	else:
		animacion.play("Idle" + esp)
