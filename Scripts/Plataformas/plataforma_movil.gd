extends Node
#region variables
@onready var platform: AnimatableBody2D = get_parent()

@export var velocidad: float = 100.0
@export var distancia: float = 200.0

var posicionInicial: Vector2
var posicionFinal: Vector2
var direccion: int = 1
#endregion

func _ready() -> void:
	posicionInicial = platform.position
	posicionFinal = posicionInicial + Vector2(distancia, 0)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	platform.position += Vector2(direccion * velocidad * delta, 0)

	if direccion == 1 and platform.position.x >= posicionFinal.x:
		platform.position = posicionFinal
		direccion = -1

	elif direccion == -1 and platform.position.x <= posicionInicial.x:
		platform.position = posicionInicial
		direccion = 1
