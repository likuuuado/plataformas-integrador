extends Node

enum Fase {
	FASEUNO,
	FASEDOS,
	TERMINADA
}

@export var tiempoFaseUno: float = 60.0
@export var tiempoFaseDos: float = 30.0
@export var velocidadFaseDos: float = 150.0
@export var aceleracionFaseDos: float = 400.0

@onready var gameUI = $"../CanvasLayer"
var faseActual: Fase = Fase.FASEUNO
var tiempoRestante: float = 0.0
@onready var segundaFase = $"../SegundaFase/Contorl"
@onready var controladorMovimiento = $"../Player/ControladorMovimiento"



func _ready() -> void:
	tiempoRestante = tiempoFaseUno
	BusSeñales.EspadaObtenida.connect(CambiarAFaseDos)
	BusSeñales.InicioAlcanzado.connect(CompletarNivel)
	BusSeñales.AnimacionMuerteTerminada.connect(MostrarDerrota)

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

func CambiarAFaseDos() -> void:
	if faseActual != Fase.FASEUNO:
		return

	faseActual = Fase.FASEDOS
	tiempoRestante = tiempoFaseDos

	controladorMovimiento.AumentarVelocidad(velocidadFaseDos,aceleracionFaseDos)
	segundaFase.ActivarFase()


func CompletarNivel() -> void:
	if faseActual != Fase.FASEDOS:
		return

	faseActual = Fase.TERMINADA
	gameUI.MostrarVictoria()
	
func MostrarDerrota() -> void:
	faseActual = Fase.TERMINADA
	gameUI.MostrarDerrota()
