extends CharacterBody2D
class_name Player




@export_category("Física")
@export var velocidade_movimento: float = 160
@export var velocidade_pulo: float = 300

@onready var colisao: CollisionShape2D = %Collision
@onready var sprite: AnimatedSprite2D = %Sprite
@onready var teto: RayCast2D = %Teto

var direcao_input: Vector2 = Vector2(0,0)

var abaixando: bool

var direcao_dano: Vector2

func _ready():
	GameState.player_danificado.connect(get_vetor_dano)

func  _physics_process(delta: float) -> void:
	
	if GameState.iframes != 0:
		velocity = direcao_dano.normalized() * 100
		move_and_slide()
		return
	
	# Cálculo de física e movimentação
	if not is_on_floor():
		velocity += get_gravity() * delta
		pass
		
	
	direcao_input = Input.get_vector("mover_esquerda", "mover_direita", "abaixar", "pular")
	
	
	if direcao_input.x != 0:
		velocity.x = direcao_input.x * velocidade_movimento
	
	else:
		velocity.x = 0.0
	
	if teto.get_collider() == null:
		abaixando = false
	
	if direcao_input.y != 0 and is_on_floor():
		
		if direcao_input.y > 0:
			velocity.y = (-velocidade_pulo)
		elif direcao_input.y < 0:
			velocity.x *= 2.0/3.0
			abaixando = true
	
	colisao.abaixando = abaixando
	
	move_and_slide()
	

func _process(delta) -> void:
	
	# Animação do sprite
	
	if GameState.iframes != 0:
		set_animacao("dano")
		return
	
	if velocity.x > 0:
		sprite.scale.x = 1
	elif velocity.x < 0:
		sprite.scale.x = -1
	
	if velocity.y < 0:
		set_animacao("jump")
	
	elif velocity.y > 0:
		set_animacao("fall")
	
	elif velocity.x != 0:
		if abaixando:
			set_animacao("rolar")
		else:
			set_animacao("run")
	
	else:
		if abaixando:
			set_animacao("abaixar")
		else:
			set_animacao("idle")
	


func set_animacao(nome: StringName) -> void:
	if sprite.animation == nome:
		return
	sprite.play(nome)

func get_vetor_dano(__, vetor: Vector2):
	direcao_dano = vetor
