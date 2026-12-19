extends Area2D
@export var Nuven:PackedScene
var Nuvens:int
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	gerar_nuvens()
	pass # Replace with function body.




func gerar_nuvens() -> void:
	while is_inside_tree():
		var inn: float = randf_range(10.0, 90.0)
		await get_tree().create_timer(inn).timeout
		print(Nuvens)
		CreatNuvem()

func CreatNuvem() -> void:
	var Nu = Nuven.instantiate()
	Nu.global_position = global_position
	get_tree().current_scene.add_child(Nu)
	Nuvens += 1
