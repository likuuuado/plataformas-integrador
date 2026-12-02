extends CharacterBody2D

#region variables
@export var velocidad: float = 50.0
@export var distanciaPatrulla: float = 100.0
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@export var gravedad: float = 980.0

#endregion

func _ready() -> void:
	sprite.play("default")

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravedad * delta
	else:
		velocity.y = 0

	move_and_slide()
