extends Area2D

var abierto: bool = false
@onready var animacion: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	body_entered.connect(DetectarPlayer)
	animacion.play("Cerrado")

func DetectarPlayer(body: Node2D) -> void:
	if abierto:
		return

	if not body.is_in_group("Jugador"):
		return

	if not body.tieneLlave:
		
		return

	AbrirCofre(body)

func AbrirCofre(body: Node2D) -> void:
	abierto = true
	body.tieneLlave = false
	animacion.play("Abriendose")
	body.ObtenerEspada()
	
	BusSeñales.EspadaObtenida.emit()
