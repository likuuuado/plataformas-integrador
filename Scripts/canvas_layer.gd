extends CanvasLayer

@onready var timerLabel: Label = $Label

func ActualizarTemporizador(tiempo: float) -> void:
	timerLabel.text = str(int(ceil(tiempo)))
