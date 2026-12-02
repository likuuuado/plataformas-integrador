extends Node

@onready var camara: Camera2D = get_parent()

@export var fuerzaSacudida: float = 8.0
@export var duracionSacudida: float = 0.7
@export var frecSacudida: float = 30.0

var tiempoRestante: float = 0.0
var posicionOriginal: Vector2

func _ready() -> void:
	BusSeñales.SacudirCamara.connect(IniciarSacudida)
	IniciarSacudida()

func _process(delta: float) -> void:
	if tiempoRestante > 0:
		tiempoRestante -= delta

		var desplazamiento = Vector2(
			randf_range(-fuerzaSacudida, fuerzaSacudida),
			randf_range(-fuerzaSacudida, fuerzaSacudida)
			)

		camara.offset = posicionOriginal + desplazamiento

	else:
		camara.offset = posicionOriginal
		
func IniciarSacudida() -> void:
	tiempoRestante = duracionSacudida
	posicionOriginal = camara.offset
