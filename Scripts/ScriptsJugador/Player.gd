extends CharacterBody2D

@onready var controladorMovimiento = $ControladorMovimiento
@onready var animControl = $AnimatedSprite2D/ControladorAnimaciones
var estaMuerto: bool = false

func _physics_process(delta: float) -> void:
	if !estaMuerto:
		controladorMovimiento.ActualizarMovimiento(delta)
		move_and_slide()


func Morir() -> void:
	if estaMuerto:
		return
	
	estaMuerto = true
	BusSeñales.SacudirCamara.emit()
	animControl.Morir()
