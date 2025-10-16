extends CharacterBody2D

#@onready var castDireita: RayCast2D = %
#@onready var castEsquerda: RayCast2D = %
@onready var casts: Dictionary = {1: %CastChaoDireita, -1: %CastChaoEsquerda}
@onready var hitbox: Area2D = %Hitbox
@onready var hurtbox: Area2D = %Hurtbox
@onready var sprite: AnimatedSprite2D = %Sprite
@onready var timer_andando: Timer = %Andando
@onready var timer_parado: Timer = %Parado

@export var dano: float = 10
@export var velocidade_movimento: float = 70

@export var tempo_parado: float = 1:
	set(valor):
		tempo_parado = valor
		%Parado.wait_time = valor
@export var tempo_andando: float = 1:
	set(valor):
		tempo_andando = valor
		%Andando.wait_time = valor

var vivo: bool = true

var direcao: float = 1

var state: String = "idle"


func _ready():
	hitbox.body_entered.connect(colidir_atacar)
	hurtbox.body_entered.connect(colidir_morrer)
	
	tempo_parado = 3
	tempo_andando = 2

func _physics_process(delta):
	
	if not vivo:
		return
	
	if not is_on_floor():
		velocity += get_gravity() * delta
		pass
	
	if state == "idle":
		if timer_parado.is_stopped():
			timer_andando.start()
			state = "run"
			direcao = -direcao
		velocity.x = 0
	elif state == "run":
		if timer_andando.is_stopped():
			timer_parado.start()
			state = "idle"
		else:
			if (casts[int(direcao)] as RayCast2D).get_collider() != null:
				velocity.x = velocidade_movimento * direcao
			else:
				state = "idle"
				timer_andando.stop()
				timer_parado.start()
	
	
	move_and_slide()
	

func _process(delta):
	
	if velocity.x > 0:
		sprite.scale.x = 1
	elif velocity.x < 0:
		sprite.scale.x = -1
	
	if not vivo:
		set_animacao("die")
		if not sprite.animation_finished.is_connected(remover):
			sprite.animation_finished.connect(remover)
		return
	
	if velocity.x != 0:
		set_animacao("run")
	else:
		set_animacao("idle")

func set_animacao(nome: StringName) -> void:
	if sprite.animation == nome:
		return
	sprite.play(nome)

func colidir_atacar(body: Node2D):
	
	if body.is_in_group("Player"):
		GameState.mudar_vida(-dano, position.direction_to(body.position))

func colidir_morrer(body: Node2D):
	
	if body.is_in_group("Player"):
		vivo = false
		var colisoes = find_children("Collision")
		for node in colisoes:
			node.set_deferred("disabled", true)

func remover():
	queue_free()
