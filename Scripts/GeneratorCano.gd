extends Area2D
@export var Canos:PackedScene
@export var DificultyManger:Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Verifei()
func Generator_Cano():
	var C= Canos.instantiate()

	C.global_position.x = global_position.x
	get_tree().current_scene.add_child.call_deferred(C)
func Verifei():
	while true:
		if not get_tree().paused:
			var _Time: float = 2.0
			var dif = DificultyManger.Dificulty
			
			if dif < 10:
				_Time = 2.0
			elif dif >= 10 and dif <= 20:
				_Time = 1.0
			else:
				_Time = 0.5
				
			await get_tree().create_timer(_Time).timeout
		
			if not get_tree().paused:
				Generator_Cano()
		else:
		
			await get_tree().process_frame
