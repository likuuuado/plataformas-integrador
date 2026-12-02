extends Node2D

@onready var animacion: AnimatedSprite2D = get_parent()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animacion.animation_finished.connect(AlTerminarAnimacion)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func Morir() -> void:
	animacion.play("Morir")

func AlTerminarAnimacion() -> void:
	if animacion.animation == "Morir":
		print("Animación de muerte terminada")
