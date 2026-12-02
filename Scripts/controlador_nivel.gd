extends Node

enum Fase {
	FASEUNO,
	FASEDOS,
	TERMINADA
}

@export var tiempoFaseUno: float = 60.0
@export var tiempoFaseDos: float = 30.0

@onready var gameUI = $"../CanvasLayer"
var faseActual: Fase = Fase.FASEUNO
var tiempoRestante: float = 0.0


func _ready() -> void:
	tiempoRestante = tiempoFaseUno

func _process(delta: float) -> void:
	if faseActual == Fase.TERMINADA:
		return

	tiempoRestante -= delta
	tiempoRestante = maxf(tiempoRestante, 0.0)

	gameUI.ActualizarTemporizador(tiempoRestante)

	if tiempoRestante <= 0:
		tiempoRestante = 0
		faseActual = Fase.TERMINADA
		$"../Player".Morir()
