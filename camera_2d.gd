extends Camera2D

var _forca_inicial: float = 0.0
var _tempo_total: float = 0.0
var _tempo_restante: float = 0.0

func shake(forca: float, tempo: float) -> void:
	_forca_inicial = forca
	_tempo_total = tempo
	_tempo_restante = tempo

func _process(delta: float) -> void:
	if _tempo_restante > 0.0:
		_tempo_restante -= delta
		
		# Calcula a força atual diminuindo suavemente conforme o tempo passa
		var proporcao := maxf(_tempo_restante / _tempo_total, 0.0)
		var forca_atual := _forca_inicial * proporcao
		
		offset = Vector2(
			randf_range(-forca_atual, forca_atual),
			randf_range(-forca_atual, forca_atual)
		)
	else:
		offset = Vector2.ZERO