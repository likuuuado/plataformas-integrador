extends CanvasLayer

@onready var timerLabel: Label = $Label
@onready var menuFinal: Control = $MenuFinal
@onready var titulo: Label = $MenuFinal/Panel/VBoxContainer/Titulo
@onready var botonReiniciar: Button = $MenuFinal/Panel/VBoxContainer/BotonReiniciar
@onready var botonSalir: Button = $MenuFinal/Panel/VBoxContainer/BotonSalir


func _ready() -> void:
	botonReiniciar.pressed.connect(ReiniciarNivel)
	botonSalir.pressed.connect(SalirDelJuego)

func ReiniciarNivel() -> void:
	get_tree().reload_current_scene()

func SalirDelJuego() -> void:
	get_tree().quit()


func MostrarVictoria() -> void:
	menuFinal.show()
	titulo.text = "Ganaste. listo eso, ya esta"

func MostrarDerrota() -> void:
	menuFinal.show()
	titulo.text = "COMO ME GUSTA EL DISEÑO IU"


func ActualizarTemporizador(tiempo: float) -> void:
	timerLabel.text = str(int(ceil(tiempo)))
