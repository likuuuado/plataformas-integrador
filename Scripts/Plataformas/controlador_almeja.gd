extends Node

#region variales
enum Estado {
	CERRADA,
	ABRIENDOSE,
	ABIERTA,
	CERRANDOSE
}

@onready var animacion: AnimatedSprite2D = $"../AnimatedSprite2D"
@onready var areaDeteccion: Area2D = $"../Area2D"
@onready var colisionPlataforma: CollisionShape2D = $"../CollisionShape2D"


@export var tiempoCerrada: float = 3.0
@export var tiempoAbierta: float = 2.0

var estadoActual: Estado = Estado.CERRADA
var tiempoRestante: float = 2.0
#endregion

func _ready() -> void:
	animacion.play("Cerrada")
	tiempoRestante = tiempoCerrada
	colisionPlataforma.disabled

	animacion.animation_finished.connect(TerminarAnimacion)
	areaDeteccion.body_entered.connect(MorderJugador)

func _process(delta: float) -> void:
	if estadoActual == Estado.CERRADA:
		tiempoRestante -= delta

		if tiempoRestante <= 0:
			Abrir()

	elif estadoActual == Estado.ABIERTA:
		tiempoRestante -= delta

		if tiempoRestante <= 0:
			CerrarAlmeja()
	
#region funciones animacion
func Abrir() -> void:
	estadoActual = Estado.ABRIENDOSE
	colisionPlataforma.set_deferred("disabled", true)
	animacion.play("Abriendose")


func CerrarAlmeja() -> void:
	estadoActual = Estado.CERRADA
	colisionPlataforma.set_deferred("disabled", false)
	animacion.play("Cerrada")
	tiempoRestante = tiempoCerrada
	

func TerminarAnimacion() -> void:
	if estadoActual == Estado.ABRIENDOSE:
		estadoActual = Estado.ABIERTA
		animacion.play("Abierta")
		tiempoRestante = tiempoAbierta

func MorderJugador(body: Node2D) -> void:
	if estadoActual != Estado.ABIERTA:
		print("La almeja no está abierta")
		return

	if not body.is_in_group("Jugador"):
		
		return

	estadoActual = Estado.CERRANDOSE
	animacion.play("Cerrandose")

#endregion
