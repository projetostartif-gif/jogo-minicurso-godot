extends Label

func _ready():
	
	atualizar(0)
	
	GameState.pontos_atualizados.connect(atualizar)
	

func atualizar(pontos: int):
	
	text = "" + str(pontos)
