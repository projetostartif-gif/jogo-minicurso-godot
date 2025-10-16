@tool
extends CollisionShape2D

@export var shape_normal: CapsuleShape2D
@export var shape_abaixado: CapsuleShape2D

#@onready var player: CharacterBody2D = find_parent("Player")
var abaixando: bool: 
	set(_abaixando):
		
		if _abaixando == abaixando:
			return
		
		abaixando = _abaixando
		
		if abaixando:
			abaixar()
		else:
			levantar()
		

@export_tool_button("alternar abaixar") var botao = alternar
	
func alternar():
	abaixando = !abaixando

func abaixar() -> void:
	
	shape = shape_abaixado
	position.y = 8

func levantar() -> void:
	
	shape = shape_normal
	position.y = 5
