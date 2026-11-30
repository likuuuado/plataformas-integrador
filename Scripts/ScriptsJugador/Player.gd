extends CharacterBody2D

@onready var controladorMovimiento = $ControladorMovimiento


func _physics_process(delta: float) -> void:
	controladorMovimiento.ActualizarMovimiento(delta)
	move_and_slide()
