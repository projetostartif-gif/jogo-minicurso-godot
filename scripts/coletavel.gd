extends Area2D

@onready var sprite: AnimatedSprite2D = %Sprite
var coletado: bool = false

func _ready() -> void:
	
	body_entered.connect(colidir)
	

func colidir(body: Node2D) -> void:
	if body.is_in_group("Player") and !coletado:
		GameState.pontos = GameState.pontos + 1
		coletado = true
		sprite.play("coletar")
		sprite.animation_finished.connect( remover )

func remover():
	queue_free()
