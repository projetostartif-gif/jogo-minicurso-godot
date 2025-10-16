extends ProgressBar

func _ready():
	
	min_value = 0
	max_value = GameState.vida_maxima
	atualizar(GameState.vida, GameState.vida_maxima)
	
	GameState.vida_atualizada.connect(atualizar)
	

func atualizar(vida: float, vida_maxima: float):
	
	value = vida
