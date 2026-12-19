extends Sprite2D
@export var duracao_fade:float
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var I:float = randi_range(1.0,1.5); scale=Vector2(I,I);
	var In = randi_range(true,false); visible=In;
	duracao_fade = randi_range(4.0,10.0)
	await get_tree().create_timer(duracao_fade).timeout
	visible=true
	ciclo_fade()

	pass # Replace with function body.


#
func ciclo_fade() -> void:
	while true:
		var tween = create_tween()
		# Vai de transparente (0.0) para visível (1.0)
		tween.tween_property(self, "modulate:a", 1.0, duracao_fade)
		await tween.finished
		
		# Pequena pausa opcional com ele visível
		await get_tree().create_timer(1.0).timeout
		
		var tween_out = create_tween()
		# Vai de visível (1.0) para transparente (0.0)
		tween_out.tween_property(self, "modulate:a", 0.0, duracao_fade)
		await tween_out.finished
		var I = randi_range(1.0,8.0)
		# Pequena pausa opcional com ele invisível
		await get_tree().create_timer(I).timeout
