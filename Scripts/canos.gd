extends Node2D
@export var Speed:float = -150.0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("fui Gerado na Posição: ", global_position)
	var I = randf_range(279.0,439.0)
	global_position.y =I
	pass # Replace with function body.

func Exited():
	while is_instance_valid(self):
		await get_tree().create_timer(1).timeout
		if global_position.x>=800:
			queue_free()
			
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position.x+=Speed*delta
	pass
