extends CharacterBody2D

@onready var controladorMovimiento = $ControladorMovimiento
@onready var animControl = $AnimatedSprite2D/ControladorAnimaciones
var estaMuerto: bool = false
var tieneLlave: bool = false
var tieneEspada: bool = false
@onready var espadaArea: Area2D = $EspadaArea

func _ready() -> void:
	espadaArea.monitoring = false
	espadaArea.body_entered.connect(BloquearEnemigo)

func _physics_process(delta: float) -> void:
	if !estaMuerto:
		controladorMovimiento.ActualizarMovimiento(delta)
		move_and_slide()
		animControl.ActualizarAnimacion()

func Morir() -> void:
	if estaMuerto:
		return
	
	estaMuerto = true
	BusSeñales.SacudirCamara.emit()
	animControl.Morir()

func ObtenerEspada() -> void:
	tieneEspada = true
	espadaArea.monitoring = true

func BloquearEnemigo(body: Node2D) -> void:
	if not body.is_in_group("Enemigos"):
		return

	var direccionImpacto = controladorMovimiento.direccion
	body.get_node("ControladorEstrella").Retroceso(direccionImpacto)
