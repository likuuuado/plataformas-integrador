extends Node

#region variables
@onready var estrella: CharacterBody2D = get_parent()
@onready var sprite: AnimatedSprite2D = $"../AnimatedSprite2D"

var velocidad: float
var distanciaPatrulla: float

var posicionInicial: Vector2
var direccion: int = 1
var gravedad: float = 980.0

var retrocediendo: bool = false
var fuerzaRetroceso: float = 250.0
var duracionRetroceso: float = 0.2
#endregion
func _ready() -> void:
	velocidad = estrella.velocidad
	distanciaPatrulla = estrella.distanciaPatrulla
	
	
	posicionInicial = estrella.global_position
	
func _physics_process(delta: float) -> void:
	if not retrocediendo:
		Patrulla()	

func Patrulla() -> void:
	var limiteIzquierdo = posicionInicial.x - distanciaPatrulla
	var limiteDerecho = posicionInicial.x + distanciaPatrulla

	if estrella.global_position.x >= limiteDerecho:
		direccion = -1

	elif estrella.global_position.x <= limiteIzquierdo:
		direccion = 1

	estrella.velocity.x = direccion * velocidad
	sprite.flip_h = direccion > 0

func ColJugador(body: Node2D) -> void:
	if body.is_in_group("Jugador"):
		print("a")
	
func Retroceso(direccionImpacto: int) -> void:
	if retrocediendo:
		return

	retrocediendo = true
	estrella.velocity.x = direccionImpacto * fuerzaRetroceso

	await get_tree().create_timer(duracionRetroceso).timeout

	retrocediendo = false
