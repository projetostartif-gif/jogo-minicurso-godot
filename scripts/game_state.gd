extends Node

signal pontos_atualizados(valor: int)
var pontos: int = 0:
	set(valor):
		if valor < 0: return
		pontos = valor
		pontos_atualizados.emit(valor)
		


var vida_maxima: float = 50


var iframes: int = 0
var iframes_valor: int = 5
var iframes_contador: float = 0
var iframes_fps: int = 20
var iframes_duracao_frame: float = 1.0 / iframes_fps

signal player_danificado(valor: float, direcao: Vector2)
#signal player_curado(valor: float)
signal vida_atualizada(valor: float, vida_maxima: float)
signal player_morto

var vida: float = vida_maxima:
	set(valor):
		vida_atualizada.emit(valor, vida_maxima)
		vida = clampf(valor, 0, vida_maxima)
		if vida <= 0:
			player_morto.emit()

func mudar_vida(mudanca: float, direcao: Vector2):
	if iframes != 0 and mudanca < 0:
		mudanca = 0
	if mudanca < 0:
		player_danificado.emit(mudanca, direcao)
		iframes = iframes_valor
	#elif mudanca > 0:
		#player_curado.emit(mudanca)
	vida = vida + mudanca

func _process(delta):
	
	processar_iframes(delta)

func processar_iframes(delta):
	if iframes == 0:
		return
	
	iframes_contador += delta
	
	if iframes_contador >= iframes_duracao_frame:
		iframes_contador -= iframes_duracao_frame
		iframes -= 1
	
