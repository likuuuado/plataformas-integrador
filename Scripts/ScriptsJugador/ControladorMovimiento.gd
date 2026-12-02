extends Node

#region variables

@onready var player: CharacterBody2D = get_parent()

@export var velocidadMaxima: float = 80.0
@export var aceleracion: float = 300.0
@export var desaceleracion: float = 1000.0
@export var gravedad: float = 900.0
@export var fuerzaSalto: float = 260.0
@export var caidaRapida: float = 2.5
@export var coyoteTime: float = 0.1

var tempCoyote: float = 0.0


var direccion: int = 1
#endregion

func ActualizarMovimiento(delta: float) -> void:
	if not player.is_on_floor():
		var gravedadActual = gravedad

		if player.velocity.y > 0 and Input.is_action_pressed("ui_down"):
			gravedadActual *= caidaRapida

		player.velocity.y += gravedadActual * delta

	if player.is_on_floor():
		tempCoyote = coyoteTime
	else:
		tempCoyote -= delta
	player.get_node("EspadaArea").position.x = absf(player.get_node("EspadaArea").position.x) * direccion


	if Input.is_action_just_pressed("ui_up") and tempCoyote > 0:
		player.velocity.y = -fuerzaSalto
		tempCoyote = 0.0

	var inputHorizontal := Input.get_axis("ui_left", "ui_right")

	if inputHorizontal != 0:
		direccion = int(sign(inputHorizontal))

		player.velocity.x = move_toward(
			player.velocity.x,
			inputHorizontal * velocidadMaxima,
			aceleracion * delta
		)
	else:
		player.velocity.x = move_toward(
			player.velocity.x,
			0.0,
			desaceleracion * delta
		)
func AumentarVelocidad(vel: float, acel : float) -> void:
	velocidadMaxima = vel
	aceleracion = acel
